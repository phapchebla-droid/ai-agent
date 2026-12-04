# SOP 1.5 – Soạn HĐLĐ / HĐDV không theo mẫu

> Trạng thái: **KHUNG – chờ trao đổi, chưa chạy thử** (dựng 04/12/2026).
> Kích hoạt: **chỉ khi được giao** (theo lệnh) – không quét, không đặt lịch.
> Skill dùng: `bla-hcns-pc-lao-dong` (kiến thức HĐLĐ chung); khi cần rà rủi ro sâu → `bla-hcns-pc-tham-dinh-hd`.

## 1. Mục tiêu
Một số người lao động có thỏa thuận riêng nên HĐ không dùng được mẫu chuẩn của luồng 1.1/1.2 (VD: HĐLĐ có điều khoản lương/thưởng/thời giờ làm việc đặc thù, HĐ dịch vụ với chuyên gia/cộng tác viên có phạm vi, phí, nghiệm thu riêng). Claude soạn HĐ theo đúng thỏa thuận và **lưu trong thư mục của nhân sự đó**.

## 2. Đầu vào (người giao cung cấp)

| Thông tin | Bắt buộc | Ghi chú |
|---|---|---|
| Họ tên / Mã NV | Có | Tra HRM để lấy phòng ban, chức danh, pháp nhân ký (BLA / BLA Academy) |
| Loại HĐ | Có | HĐLĐ (thử việc / XĐTH / KXĐTH) hoặc HĐ dịch vụ |
| Nội dung thỏa thuận riêng | Có | Công việc/phạm vi, thời hạn, lương/phí, cách trả, thời giờ làm việc, địa điểm, điều khoản đặc biệt |
| Tài liệu kèm theo | Không | Email/tin nhắn thỏa thuận, bản HĐ cũ, đề xuất của phòng ban |

Thiếu thông tin bắt buộc → hỏi một lần, dạng bảng.

## 3. Các bước

| Bước | Việc | Ghi dữ liệu? |
|---|---|---|
| 1. Tra cứu | Tra HRM (`/hrm/employees?status=active`): mã NV, phòng ban cấp 1, chức danh, HĐ đang có. Xác định số lần HĐ theo loại và pháp nhân (để đặt tên file) | Không |
| 2. Chọn khung | Lấy mẫu gần nhất trong `00. Mẫu Hợp đồng, Cam kết` (`1PdZHxQESOAVOd1GznM3hV0pTjlxAj5Vo`) làm khung (thông tin các bên, điều khoản chung) rồi viết lại phần thỏa thuận riêng. Không có mẫu gần → soạn mới | Không |
| 3. Rà pháp lý | HĐLĐ: đủ nội dung bắt buộc tại Điều 21 BLLĐ 2019. HĐDV: theo Điều 513–521 BLDS 2015. **Cảnh báo HĐDV "trá hình"**: nếu có việc làm, trả công và chịu quản lý, điều hành thì vẫn bị coi là HĐLĐ (khoản 1 Điều 13 BLLĐ 2019) → báo rủi ro (BHXH, thuế TNCN). Điều khoản trái luật/bất lợi cho NLĐ dưới mức luật → báo, không tự sửa thỏa thuận | Không |
| 4. Trình phương án | Trình trong chat: mẫu làm khung, các điều khoản thay đổi/thêm so với mẫu, rủi ro, tên file, thư mục lưu | Không |
| 5. Tạo file | Khi PC đồng ý: tạo Google Docs **trực tiếp trên Drive** (không dựng Word rồi tải lên) trong `01. Bản soạn thảo` › phòng ban › `[Mã NV] [Họ và tên]`. Chưa có thư mục nhân sự → tạo theo chuẩn này | Có – xác nhận |
| 6. Báo cáo | Gửi link file; ghi `nhat-ky/YYYY-MM-DD.md` (loại HĐ, link, điểm đặc thù đã soạn) | — |

**Không tự nhập**: số CCCD/hộ chiếu, MST cá nhân, số sổ BHXH, số tài khoản ngân hàng → để trống cho HCNS điền.

## 4. Đầu ra
- File Google Docs trong thư mục soạn thảo của nhân sự, tên theo chuẩn mục 3.3 skill lao động (không đuôi .pdf), VD:
  - `HĐLĐ lần 2 - Nguyễn Văn A`
  - `HĐDV lần 1 (BLA Academy) - Nguyễn Văn A`
- Kèm phụ lục lương / CKBM nếu thỏa thuận có (hỏi khi chưa rõ).
- Danh sách điều khoản khác mẫu + rủi ro (trong chat và nhật ký).

## 5. Quyền tự động & giới hạn
- Không có ủy quyền tự động: áp dụng quy tắc 6.1 của `../../CLAUDE.md` – trình trước, tạo file khi được đồng ý.
- Không sửa file mẫu gốc; không đổi nội dung thỏa thuận đã chốt giữa công ty và NLĐ – chỉ cảnh báo.
- Không xóa file/thư mục.

## 6. Việc cần trao đổi trước khi chạy thử
1. Khi giao việc có được tạo file luôn (bỏ bước 4 trình phương án) không?
2. Có tạo HĐ điện tử trên HRM (như luồng 1.1) cho các HĐ này không?
3. Có ghi một dòng Todolist (`[1.5] …`, trạng thái `AI đã làm - chờ kiểm tra`) không?
4. Có cần lưu kho "điều khoản đặc thù hay dùng" để lần sau soạn nhanh hơn không?
