# SOP 2.4 · SOẠN HĐ MẪU HỌC VIÊN & GẮN MÃ Ô ĐIỀN ERP CTR

Trạng thái: **đã chạy lần đầu** (08–10/12/2026 – HĐ Tư vấn du học nghề Visa 17, PC chốt 09/12/2026, gắn mã CTR 10/12/2026). Skill: `bla-hcns-pc-soan-hd-mau`.

## 0. Phạm vi
Soạn **mẫu** HĐ ký với học viên cho chương trình/gói mới hoặc thay đổi chính sách (TVDH, đào tạo, KTX…), rồi đưa mẫu lên ERP CTR để sale in HĐ tự động. Duyệt từng HĐ học viên đã lập → session 2.1. HĐ kinh tế với đối tác → 2.2.

## 1. Nguồn
| Nguồn | Vị trí |
|---|---|
| Thư mục mẫu HĐ dịch vụ năm 2026 (`00. HỢP ĐỒNG DỊCH VỤ BLA 2026`) | Drive `1dKmXZqXfwH_dPhECZTkLuccGDHczFlMQ` |
| Mẫu HĐ TVDH nghề (18B) – form chuẩn để copy | Doc `1NbOKJTpMbWuNFD1N478HopUHayC_YkZ_lyBMoo3Kwzk` |
| Ví dụ đã làm: HĐ TVDH nghề – Chương trình Visa 17 | Doc `1RmABn7hyyjK45E8F80jCddQ0U_xsQ-UCzrxmceBU0L4` |
| **Tinh thần chung chính sách hoàn phí HĐ TVDH** (7 nguyên tắc + ghi chú PC khi soạn mẫu) – **đọc trước khi soạn PL hoàn phí** | Doc `1VDZF9Yc3XwC3UhM9jO424qknhiMqfPLhA5AJjGgWlzE` (thư mục mẫu TVDH `19RB2EsMHYF-IHpLNuuNaWmMJdQRLg4eO`) |
| Thông báo/QĐ BĐH về chương trình, giá, ưu đãi | HRM › Tin tức (`/hrm-news/...`), sổ 00C |
| Mẫu biểu HĐ trên CTR | `https://tiengduc.bla.vn/ctr/document-templates` → `/<id>/edit` (danh sách "Ô điền dùng trong Word" ở cuối trang) |
| Chính sách gói (giá gói, các đợt trả, mẫu áp dụng) | CTR › Chính sách & mẫu › Chính sách hợp đồng (`/ctr/policies/edit?code=…`) |
| Memo định vị pháp lý liên quan (nếu có) | `../P4-tu-van-phap-ly/dau-ra/4.2/` |

## 2. Các bước
1. **Nhận việc**: loại HĐ, chương trình, căn cứ nội bộ, mẫu gốc gần nhất, pháp nhân ký. Hỏi gọn một lần những gì chưa rõ.
2. **Nghiên cứu**: điều kiện chương trình từ nguồn chính thức (ĐSQ, văn bản luật) – chưa đối chiếu thì ghi "chưa xác minh"; định vị pháp lý của dịch vụ (VD: TVDH, không phải đưa người đi làm việc ở nước ngoài theo Luật 69/2020/QH14); không bịa điều luật.
3. **Dựng dự thảo**: `copy_file` mẫu gốc vào thư mục năm → đổi tên `N. Hợp đồng … (dự thảo dd/mm/yyyy)` → sửa tại chỗ (Docs API). Tab: `Hợp đồng` · `Phụ lục` · `Ghi chú PC (xóa trước khi dùng)` – ghi căn cứ, cách hiểu ưu đãi, việc cần BĐH chốt.
4. **Phí & hoàn phí**: theo checklist mục 3.
5. **Vòng góp ý**:
   - PC tự sửa trên Docs → đọc lại toàn bộ phần bị đổi, đồng bộ: đánh số dòng, dẫn chiếu điều/khoản, ghi chú, câu "theo Điều … Phụ lục …".
   - Góp ý của sếp → bảng phân tích: Vị trí · Hiện tại · Đề xuất sửa · Lý do · Ai chốt (PC / BĐH / luật sư / HCNS). Chỉ sửa khi người dùng bảo sửa.
6. **Chốt**: ghi `nhat-ky/YYYY-MM-DD.md`: link bản chốt, những điểm đã nêu nhưng PC không đưa vào, việc còn lại trước khi ban hành (xóa tab Ghi chú PC, BĐH duyệt, kế toán xác nhận lộ trình thu…).
7. **Gắn mã CTR**: mục 4.

## 3. Checklist nội dung HĐ mẫu (bài học lần Visa 17)
| Nhóm | Kiểm tra |
|---|---|
| Định vị | Tên HĐ, căn cứ (BLDS 2015, Luật Giáo dục, NĐ về TVDH, Luật BVQLNTD 2023), "Xét rằng", thuật ngữ – thống nhất một định vị; loại trừ rõ việc không làm (tìm doanh nghiệp, việc làm, dịch vụ ở nước ngoài) |
| Phạm vi | Gói việc làm thật sự (tư vấn, hướng dẫn hồ sơ, bồi dưỡng trước khi đi…), khớp lộ trình PL1 cột Bên A ↔ cột Bên B |
| Phí | Giá bằng VNĐ; điều chỉnh tỷ giá (nếu có) nên hai chiều có trần/sàn; lộ trình thu khớp với mốc giai đoạn; ưu đãi trừ vào đợt nào, điều kiện thu hồi |
| Hoàn phí | Mỗi **điều kiện hoàn phí** đều có **dòng tương ứng** trong bảng (hoặc câu dự phòng); khấu trừ không vượt số đã nộp; phí bên thứ ba loại trừ; **thời hạn hoàn tiền**; khấu trừ tính theo giá trị gốc khi có ưu đãi; **mốc chứng minh** chuyển giai đoạn (thông báo bằng văn bản qua kênh liên lạc chính thức); không để "theo quyết định của Bên A" |
| Dẫn chiếu | Mọi "Điều x.y" trỏ đúng (VD bất khả kháng nằm ở Điều 9.1 chứ không phải 10.1); điều bất khả kháng có lối chấm dứt nếu PL hoàn phí dẫn chiếu tới |
| Rủi ro pháp lý | Không giữ hộ chiếu/visa/giấy tờ gốc để ép thanh toán (dùng lãi chậm trả, quyền chấm dứt, bảo lãnh thanh toán của phụ huynh); điều khoản HĐ theo mẫu không rõ → bất lợi cho bên soạn (BLDS 2015 Điều 405 – chưa xác minh khoản) |
| Thông tin cố định | Địa chỉ cơ sở, tài khoản nhận tiền còn đúng (đối chiếu kiểm kê P3) |
| PL xác nhận rủi ro | Học viên tick từng ô; có dòng "không phải dịch vụ đưa người đi lao động" khi chương trình có yếu tố làm thêm |

## 4. Gắn mã ô điền ERP CTR
### 4.1 Danh mục mã (đọc lại trên trang mẫu trước mỗi lần làm – hệ thống có thể thêm mã)
| Nhóm | Mã |
|---|---|
| Hợp đồng | `${so_hop_dong}` `${ngay}` `${thang}` `${nam}` `${goi_ten}` `${goi_ma}` `${ma_combo}` `${khoa_hoc}` `${khoa_hoc_danh_sach}` |
| Học viên | `${hoc_vien_ten}` `${ngay_sinh}` `${gioi_tinh}` `${cccd}` `${cccd_cap}` `${dien_thoai}` `${email}` `${dia_chi}` |
| Phụ huynh / giám hộ | `${phu_huynh_ten}` `${phu_huynh_cccd}` `${phu_huynh_cccd_cap}` `${phu_huynh_dien_thoai}` `${phu_huynh_ngay_sinh}` `${phu_huynh_gioi_tinh}` `${phu_huynh_email}` `${phu_huynh_dia_chi}` `${phu_huynh_quan_he}` |
| Tiền | `${gia_niem_yet}` (giá gói) `${ma_giam_gia}` `${giam_gia}` (số tiền giảm) `${gia_tri}` (giá trị HĐ) `${gia_tri_bang_chu}` |
| Pháp nhân (lấy ở HRM › Pháp nhân) | `${phap_nhan_ten}` `${phap_nhan_mst}` `${phap_nhan_dkkd}` `${phap_nhan_loai_dia_chi}` `${phap_nhan_dia_chi}` `${phap_nhan_dai_dien}` `${phap_nhan_chuc_vu}` `${phap_nhan_dien_thoai}` `${phap_nhan_email}` `${phap_nhan_tai_khoan}` |
| Ký online (ảnh; mẫu không có thì hệ thống tự thêm khối ký cuối HĐ) | `${chu_ky_dai_dien}` `${con_dau}` `${chu_ky_khach}` `${ngay_ky}` |
| Bảng khoá học (một dòng bảng) | `${khoa_stt}` `${khoa_ten}` `${khoa_noi_dung}` `${khoa_chi_phi}` `${khoa_chon}` |
| Bảng ưu đãi tặng kèm (một dòng bảng) | `${uu_dai_stt}` `${uu_dai_ten}` `${uu_dai_gia_tri}` `${uu_dai_chon}` `${uu_dai_tong}` |
| Lịch trả (một dòng bảng, mỗi đợt thành một dòng) | `${dot_stt}` `${dot_ten}` `${dot_so_tien}` `${dot_han}` (hạn = ngày tính từ "Số ngày" trong chính sách) |

### 4.2 Cách gắn (đã chốt với PC 10/12/2026)
| Chỗ trong HĐ | Gắn |
|---|---|
| "Số: ……" và mọi "Đính kèm/Hợp đồng số ……" ở phụ lục | `${so_hop_dong}` |
| "Hôm nay, ngày … tháng … năm … tại …" | `${ngay}` `${thang}` `${nam}` `${phap_nhan_ten}` |
| Khối Bên A | tên, MST, nhãn + địa chỉ, ĐT, email, đại diện, chức vụ → mã `phap_nhan_*` |
| Khối Bên B, người giám hộ, bảng liên lạc (Điều 8.3) | mã học viên / `phu_huynh_*` |
| CCCD "… cấp ngày … tại …" | `${cccd} – Ngày, nơi cấp: ${cccd_cap}` (tương tự phụ huynh) |
| Ô ký Bên A (HĐ + từng PL) | dưới "(Ký và đóng dấu)": `${con_dau}${chu_ky_dai_dien}` rồi dòng `${phap_nhan_dai_dien}` |
| Ô ký Bên B (HĐ + từng PL) | `${chu_ky_khach}` rồi dòng `${hoc_vien_ten}`; ô người giám hộ: `${phu_huynh_ten}` |
| PL xác nhận "Tôi, ……" | `${hoc_vien_ten}` |
| **Bảng lịch thanh toán** | **Giữ nguyên chữ PC** (PC chốt). Chỉ thay sang dòng `${dot_...}` khi PC yêu cầu – lúc đó hạn theo sự kiện phải giữ ở chỗ khác |
| Dòng "Ưu đãi" trong bảng phí | `${giam_gia}` |
| Câu tổng giá trị + bằng chữ, tài khoản ngân hàng | Để chữ cố định, trừ khi PC muốn và ý nghĩa mã khớp |

### 4.3 Kiểm tra & bàn giao
- Đọc lại: liệt kê các mã đã gắn, xác nhận không còn "………" chờ điền (trừ chỗ cố ý để chữ).
- Mở chính sách áp dụng mẫu trên CTR, đối chiếu giá gói, số đợt, tên đợt với HĐ → báo lệch (không tự sửa).
- Người dùng: Google Docs → Tệp → Tải xuống → .docx → kiểm tra đủ các phụ lục (Docs nhiều tab) → CTR mẫu `<id>` → chọn file → **Lưu mẫu** → xem "Ô điền tìm thấy" → "Xem trước bằng dữ liệu mẫu".
- Xuất riêng một tab của Docs: mở `https://docs.google.com/document/d/<id>/export?format=docx&tab=<tabId>` bằng Chrome của người dùng (không kéo theo các tab khác). Khi người dùng yêu cầu Claude tải lên: điền sẵn, hỏi xác nhận rồi mới lưu.
- In thử: `/ctr/document-templates/<id>/preview?contract_id=<ID HĐ cùng pháp nhân>` – dữ liệu mẫu để trống phần pháp nhân, phải thử với HĐ thật mới thấy Bên A và tài khoản.
- **Tạo chính sách mới (cập nhật 24/12/2026)**: `/ctr/policies` → Thêm chính sách. Mã không đổi được sau khi lưu. Giá, lịch trả, hoa hồng **lấy từ CRM**: phải có sản phẩm CRM trùng mã chính sách và giá đang áp dụng thì mới bật được. Tài khoản Pháp chế không có quyền CRM (403) → lưu chính sách ở trạng thái tắt, chuyển người có quyền CRM đặt giá.

## 5. Giới hạn
- Không tự Lưu mẫu, không sửa chính sách/giá gói trên CTR, không gửi HĐ cho học viên.
- Mức phí, giá trị HĐ, dữ liệu học viên: không ghi vào file đẩy GitHub (chỉ ghi ở `nhat-ky/`, `dau-ra/`).
