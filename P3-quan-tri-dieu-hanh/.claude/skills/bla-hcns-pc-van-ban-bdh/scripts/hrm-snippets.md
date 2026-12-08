# Đoạn JS thao tác HRM (chạy bằng javascript_tool của Claude in Chrome)

Lưu ý chung:
- Kết quả trả về có chứa URL kèm `_token`/cookie sẽ bị chặn ("BLOCKED: Cookie/query string data") → chỉ trả về chuỗi tự tạo (trạng thái, số đếm), không trả URL có tham số.
- Lệnh bấm nút gây chuyển trang → dùng `setTimeout(()=>btn.click(),50)` và trả về ngay, không `await` qua lúc chuyển trang.

## 1. Tải PDF lên HRM
```js
// (a) chèn ô chọn file tạm, rồi dùng find("claude temp pdf upload") + file_upload(paths=[...])
const i=document.createElement('input'); i.type='file'; i.multiple=true; i.id='claudeTmpUpload';
i.setAttribute('aria-label','claude temp pdf upload'); i.style.cssText='position:fixed;top:5px;left:5px;z-index:99999';
document.body.appendChild(i); 'ok'
```
```js
// (b) gửi từng file lên trình tải của CKEditor, nhận link /upload/...pdf
const c=CKEDITOR.instances.inputContent.config, inp=document.getElementById('claudeTmpUpload'), out={};
for(const f of inp.files){const fd=new FormData(); fd.append('upload',f);
  const j=await (await fetch(c.filebrowserUploadUrl+'&responseType=json',{method:'POST',body:fd})).json();
  out[f.name]=j.url;}
inp.remove(); JSON.stringify(out)
```
Kiểm tra: `fetch(url,{method:'HEAD',credentials:'omit'})` → 200, `application/pdf`.

**Kiểm tra dung lượng TRƯỚC khi tải** (`ls -la`; người dùng chốt 01/12/2026). Ô đính kèm trên form HRM giới hạn 2 MB; đường tải CKEditor ở bước (b) nhận tới **5 MB** (từ chối file 6,2 MB ngày 08/12/2026). Chọn cách nhanh, ít token nhất: ≤ 500 KB → tải thẳng; lớn hơn → cắt nhỏ như dưới (làm trên máy, không gửi file ra ngoài). Không dùng trang nén PDF trên mạng cho văn bản nội bộ có mức giá/nhân sự (dữ liệu mật) – nếu cần nén thì hỏi người dùng hoặc nhờ họ xuất lại scan chất lượng thấp hơn.

**PDF > 5 MB → nén ngay trong trình duyệt** (làm 08/12/2026, 6,2 MB → 2,9 MB, không gửi ra ngoài): ghép file từ các phần như dưới → đọc bytes thành chuỗi latin1 → tìm cây trang (/Pages, /Kids theo thứ tự) → lấy ảnh /DCTDecode của từng trang → createImageBitmap → OffscreenCanvas rộng 1500 px → convertToBlob jpeg 0,72 → dựng PDF tối giản (catalog, pages; mỗi trang: page A4 595×H + content q 595 0 0 H 0 0 cm /Im0 Do Q + ảnh DCTDecode; xref) → mở blob kiểm tra đủ trang, đọc rõ → tải lên như bước (b). Chỉ dùng cho bản scan (mỗi trang một ảnh JPEG).

**File lớn (> ~500 KB) làm Chrome rớt kết nối khi `file_upload`** (gặp 01/12/2026 với scan 2,4 MB): `split -b 250k -d <pdf> parts/q` → gán `inp.onchange=()=>{for(const f of inp.files) window.__parts.push(f); inp.value=""}` → `file_upload` từng phần, gọi song song vẫn giữ đúng thứ tự (kiểm tra vài byte tại offset 1000 của từng phần), nếu Chrome rớt kết nối thì làm MỖI LẦN MỘT LỆNH → `new File([new Blob(window.__parts)],"<tên>.pdf",{type:"application/pdf"})` → kiểm tra kích thước khớp, đầu `%PDF-`, cuối `%%EOF` → gửi như bước (b) → xóa thư mục parts.

## 2. Điền form tạo bài (`/hrm-new-create`)
```js
const q=n=>document.querySelector('[name="'+n+'"]');
q('title').value=TITLE; q('type').value='announcement'; q('status').value='published'; q('priority').value='High';
q('issued_at').value='YYYY-MM-DD'; q('notify_status').value='True'; q('short_description').value=SD;
q('audience_type').value='Department'; // hoặc 'Company' / 'Employee'
q('audience_type').dispatchEvent(new Event('change',{bubbles:true}));
CKEDITOR.instances.inputContent.setData(HTML);
// phòng ban
const want=['1','2','10','11','12','13','14' /* ... */];
document.querySelectorAll('input[name="departments[]"]').forEach(c=>{const w=want.includes(c.value); if(c.checked!==w) c.click();});
[...document.querySelector('input[name="departments[]"]').closest('.modal').querySelectorAll('button')]
  .find(b=>b.innerText.trim()==='Xong').click();
// ảnh bìa bắt buộc
const b=await (await fetch('/images/logo-bla.png')).blob(); const dt=new DataTransfer();
dt.items.add(new File([b],'logo-bla.png',{type:'image/png'})); q('photo').files=dt.files;
q('photo').dispatchEvent(new Event('change',{bubbles:true}));
(document.body.innerText.match(/Bạn đã chọn \d+ (phòng ban|nhân viên)/)||['?'])[0]
```
Gửi riêng một nhân viên (VD bài nháp cho người dùng xem): `audience_type='Employee'`, tick `employees[]` có nhãn tên người dùng, bấm "Xong" → ô ẩn `employee_ids` thành `;<mã>;`.

Mẫu HTML nội dung:
```html
<p style="text-align:center"><strong>THÔNG BÁO</strong><br><em>V/v …</em><br>Số: 000/2026/TB-BĐH – Hà Nội, ngày … tháng … năm 2026</p>
<p>Đoạn mở đầu…</p>
<p><strong>I. …</strong></p><ul><li><strong>Nhãn:</strong> nội dung</li></ul>
<table style="border-collapse:collapse;width:100%"><tr><th style="border:1px solid #000;padding:4px">…</th></tr>…</table>
<p><strong>Chi tiết Thông báo xem <a href="https://tiengduc.bla.vn/upload/…pdf" target="_blank">Tại đây</a></strong></p>
```

## 3. Bấm đăng / cập nhật
```js
setTimeout(()=>[...document.querySelectorAll('button')].find(b=>b.innerText.trim()==='Thêm bài viết').click(),50); 'clicked'
// trang sửa: 'Cập nhật bài viết'
```

## 4. Kiểm tra danh sách `/hrm/news`
```js
[...document.querySelectorAll('tr')].slice(1,5).map(r=>[0,1,4,5,6].map(i=>r.cells[i]?.innerText.replace(/\s+/g,' ').slice(0,120)).join(' || ')).join('\n')
```
Cột: 0 MS · 1 Tiêu đề · 4 Đối tượng · 5 Gửi thông báo · 6 Trạng thái.
