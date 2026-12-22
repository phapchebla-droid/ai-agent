---
name: bla-hcns-pc-thu-tuc-hanh-chinh
description: >-
  Quy trình làm thủ tục hành chính & giấy phép cho các pháp nhân BLA (P5): đăng ký doanh nghiệp/thay đổi ĐKKD, chi nhánh,
  địa điểm kinh doanh; giấy phép trung tâm ngoại ngữ, tư vấn du học, liên kết thi TELC; giấy phép lao động, dịch vụ việc làm,
  đưa NLĐ đi nước ngoài; XNC, PCCC, sở hữu trí tuệ, đầu tư ra nước ngoài. Dùng khi người dùng hỏi "làm thủ tục…", "xin giấy phép…",
  "có cần xin phép không", "điều kiện cấp phép", "soạn hồ sơ nộp Sở", "nộp trực tuyến", "hồ sơ bị yêu cầu bổ sung",
  "giấy phép sắp hết hạn", "biểu mẫu mới nhất".
---

# THỦ TỤC HÀNH CHÍNH & GIẤY PHÉP (P5)

Đọc `../../../CLAUDE.md` (agent tổng, 6 agent con, quy tắc nhánh) trước khi làm. Quy trình gốc QT.HCNS.PC.13.

## 1. Bảy bước cho mọi thủ tục
| Bước | Việc | Ai | SOP |
|---|---|---|---|
| 1 | Tiếp nhận: thủ tục gì, pháp nhân nào, mục tiêu kinh doanh, căn cứ nội bộ, hạn → mở mã `TT-YYYY-NNN` trong `nhat-ky/so-thu-tuc.md` | Tổng | 5.1 |
| 2 | Tra thẻ thủ tục + hồ sơ lần trước; kiểm tra quy định/biểu mẫu có đổi | ④ | 5.5 |
| 3 | Phương án + đánh giá điều kiện → PC/BĐH chọn | ① ② | 5.1 |
| 4 | Soạn hồ sơ (checklist, đơn/tờ khai, văn bản nội bộ) | ③ | 5.2 |
| 5 | Thẩm tra độc lập → sửa | ⑥ → ③ | 5.2 |
| 6 | Hướng dẫn nộp; **người dùng tự đăng nhập, ký số, thanh toán, bấm Nộp**; ghi mã hồ sơ, hẹn trả; theo dõi bổ sung | ⑤ | 5.3 |
| 7 | Lưu kết quả, cập nhật Sheet giấy phép, Calendar hạn, việc kéo theo; nhật ký | Tổng | 5.3, 5.4 |

Thủ tục lặp lại, hồ sơ lần trước còn dùng được → gộp bước 3 (chỉ kiểm tra điều kiện có thay đổi không).

## 2. Giao agent con
Dùng phiếu `mau/phieu-giao-viec.md`. Agent con chỉ đọc + ghi nháp `dau-ra/`. Agent tổng kiểm tra kết quả trước khi trình (căn cứ có nguồn? thông tin pháp nhân khớp ĐKDN? việc người dùng phải tự làm đã rõ?).

## 3. Khi trình người dùng
- Bảng ngắn: kết luận → việc cần PC/BĐH quyết → việc người dùng tự làm → mốc thời gian.
- Tư vấn: khung 6 phần (GEMINI.md). Căn cứ chưa tra → "chưa xác minh".
- Ghi Drive (Google Docs sửa trực tiếp), Sheet, Calendar, Todolist: trình trước, mỗi lần ghi xác nhận riêng.

## 4. Lỗi hay gặp (bổ sung dần từ thực tế)
- Dùng tên cơ quan/địa chỉ trước sắp xếp 2025.
- Mã ngành lấy từ văn bản nội bộ thay vì ĐKDN hiện hành.
- Thông tin người đại diện, trụ sở không thống nhất giữa NQ, đơn và giấy ủy quyền.
- Quên thủ tục kéo theo (thông báo địa bàn, PCCC, cập nhật mẫu HĐ, nghĩa vụ báo cáo).
