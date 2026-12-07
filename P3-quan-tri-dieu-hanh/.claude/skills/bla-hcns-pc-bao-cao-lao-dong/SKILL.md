---
name: bla-hcns-pc-bao-cao-lao-dong
description: Skill chung cho các báo cáo lao động định kỳ (nhóm LĐ-xx) nộp cơ quan nhà nước – hiện có module LĐ-01 Báo cáo tình hình sử dụng lao động (6 tháng/lần, Sở Nội vụ Hà Nội) cho BLA và BLA Academy; các báo cáo LĐ khác sẽ được nạp thêm khi đến kỳ. Module LĐ-01: – lập danh sách từ file BHXH + HRM, dựng file Excel theo mẫu 145 của cổng hces.vn (và mẫu cũ congvieclam.hanoi.gov.vn), nhập lên cổng, kiểm tra ô đỏ để người dùng ký/nộp. Dùng khi người dùng nhắn "báo cáo sử dụng lao động", "LĐ-01", "báo cáo 145", "nộp báo cáo lao động Hà Nội", "hces.vn", "tình hình sử dụng lao động", hoặc khi nhắc báo cáo LĐ-01 đến mốc.
---

# Báo cáo lao động định kỳ (nhóm LĐ-xx · P3 · 3.3)

Kế thừa quy tắc `../../../CLAUDE.md` (P3) và gốc. Claude **chỉ nhập liệu**; **không ký, không bấm "Tiếp tục/Nộp", không nhập mật khẩu** – người dùng tự làm. Dữ liệu NLĐ (tên, CCCD, lương) là **mật**: không đưa ra dịch vụ ngoài, không ghi vào URL, không commit file Excel/nhật ký.

## 0. Danh mục báo cáo lao động (nạp thêm khi đến kỳ)
| Mã | Báo cáo | Trạng thái |
|---|---|---|
| LĐ-01 | Báo cáo tình hình sử dụng lao động (Sở Nội vụ HN, 6 tháng) | Đã có quy trình – mục 1–4 dưới đây |
| LĐ-xx khác | Chờ người dùng nạp khi đến kỳ (đối chiếu Sheet "Báo cáo định kỳ - BLA") | Chưa có – khi nạp: thêm một module mới (mục 5, 6…) và một dòng vào bảng này |

Quy tắc chung của cả nhóm: Claude chỉ nhập liệu/dựng file; người dùng ký, nộp; nhắc mốc 20/10/5/3 ngày do lượt quét 3.3 làm.

## 1. Module LĐ-01 – thông tin cố định
| Mục | Nội dung |
|---|---|
| Kỳ báo cáo / hạn | 6 tháng đầu (01/01–30/06) và 6 tháng cuối (01/07–31/12); hạn theo Sheet "Báo cáo định kỳ - BLA" (kỳ 6 tháng cuối 2026: 05/12/2026) |
| Đơn vị lập | **Riêng** BLA (Tập đoàn) và BLA Academy – mỗi MST một tài khoản cổng |
| Cổng hiện hành | **https://hces.vn/tinh-hinh-su-dung** (Cổng TT việc làm Hà Nội, mới từ 12/2026). Cổng cũ `congvieclam.hanoi.gov.vn` chỉ còn để tham khảo |
| Kính gửi | Sở Nội vụ TP Hà Nội |
| Lĩnh vực | "Giáo dục" (cả hai đơn vị) |
| Thư mục làm việc | `dau-ra/bc-su-dung-ld-<kỳ>/` (`upload/` file cổng cũ, `cong-moi/` file cổng mới, file đối chiếu nội bộ – **không upload**) |

## 2. Các bước
1. **Nguồn**: file BHXH người dùng xuất từ phần mềm BH (danh sách đang đóng) + HRM `/hrm/hrm-working-contract` (số HĐ, loại, thời hạn) + báo cáo kỳ trước (ngày bắt đầu đóng BHXH). Kỳ sau: dùng nút **"Lấy danh sách từ báo cáo trước"** trên cổng rồi cập nhật thay đổi – nhanh hơn dựng lại.
2. **Phạm vi NLĐ**: chỉ người **đang làm việc tại thời điểm lập** (nghỉ trong kỳ → bỏ, trừ khi người dùng chốt nộp trước ngày nghỉ); không kê CTV/HĐDV; thử việc chưa đóng BH không kê.
3. **Lập danh sách** (dòng/NLĐ): họ tên, mã BHXH, ngày sinh, giới tính, CCCD/hộ chiếu, chức danh, **vị trí việc làm** (chọn đúng 1: Nhà quản lý / Chuyên môn kỹ thuật bậc cao / bậc trung / Khác – AI đề xuất, PC rà), lương, loại HĐLĐ (đúng 1 loại: không xác định thời hạn, xác định thời hạn + ngày kết thúc, khác), ngày bắt đầu đóng BHXH (ngày báo tăng thực tế trên eBHXH, không ghi 01/01, 01/07 hàng loạt). HĐ lấy theo HRM; lệch BHXH → tô vàng + ghi file đối chiếu nội bộ (không đưa ghi chú nội bộ vào cột 27 của file nộp).
4. **Dựng file Excel theo mẫu cổng mới** (tải "Tải file mẫu" – cần người dùng đồng ý tải; mẫu `/mau/mau-bao-cao-145.xlsx`):
   - Sheet1, cột A:AA; tiêu đề dòng 1–3, số cột dòng 4, **dữ liệu từ dòng 5**; xóa dòng mẫu.
   - **Mọi cột ngày (D, T, U, V, W, X, Y, Z) và STT, mã BHXH, CCCD phải là chuỗi (NumberFormat `@`), ngày dạng `dd/mm/yyyy`** – ngày dạng số serial cổng đọc thành "37271"/"45170" và báo "không đọc được". Sau khi dán, quét mọi ô số 20000–60000 ở các cột ngày để đổi sang chuỗi.
   - Dán giá trị: `Range.Copy` rồi `PasteSpecial(12)`; lưu `SaveAs(path,51)`.
   - File của cổng cũ (tiêu đề dòng 16–18, dữ liệu từ dòng 20) **không đọc được** trên cổng mới.
5. **Nhập lên cổng** (Chrome, người dùng đã đăng nhập đúng tài khoản – kiểm tra tên/MST ở góc phải trước khi nhập):
   - `find` "file-input" → `file_upload` vào input ẩn của "Nhập Excel/CSV" (giới hạn <10 MB).
   - Hộp thoại phải báo "Đọc được N lao động", đủ cột, **không cảnh báo** (cảnh báo "Dòng N: … không đọc được" → sửa ô trong file, tải lại). Bấm "Nhập N lao động".
   - Điền "Lĩnh vực hoạt động" = Giáo dục (địa chỉ, SĐT, email cổng đã có sẵn từ tài khoản – chỉ kiểm tra).
   - Kiểm tra cuối trang: "Tổng số: N người (nam x, nữ y)" khớp danh sách; không còn ô đỏ (rê chuột xem lý do). Cổng tự lưu nháp.
6. **Bàn giao người dùng**: nêu tổng số, các dòng cần rà (vị trí việc làm AI đề xuất, ô tô vàng/cam, ghi chú thai sản/tái ký), rồi người dùng **ký và nộp** (PDF bản ký đóng dấu nếu cổng yêu cầu).
7. **Sau khi nộp**: cập nhật Sheet "Báo cáo định kỳ - BLA" (cột "Đã nộp") và ghi nhật ký `nhat-ky/` – **chỉ ghi khi người dùng đồng ý** (quy tắc 6.1).

## 3. Lỗi đã gặp
| Hiện tượng | Nguyên nhân / cách xử lý |
|---|---|
| "Không tìm thấy dòng tiêu đề có cột 'Họ tên'" | Dùng file mẫu cổng cũ → dựng lại trên mẫu 145 |
| "Ngày sinh/ngày '45170' không đọc được" | Ô ngày là số serial → đổi sang chuỗi dd/mm/yyyy (quét cả cột T–Z) |
| Giới tính "Chọn" sau khi nhập | Giá trị không đúng "Nam"/"Nữ" |
| Số giấy tờ trùng giữa các dòng | CCCD/hộ chiếu phải khác nhau; kiểm tra Excel trước |
| `file_upload` từ chối | File ≥10 MB hoặc sai đường dẫn tuyệt đối |
| Excel/WPS COM: `CutCopyMode=0` báo lỗi | Bỏ qua; .ps1 tiếng Việt phải lưu UTF-8 **có BOM** |

## 4. Giới hạn
Không nộp hồ sơ lên cổng, không ký số, không nhập mật khẩu/OTP; không tự điền CCCD/MST cá nhân ngoài dữ liệu người dùng giao trong file nguồn; không đẩy GitHub file Excel/nhật ký (đã `.gitignore`).
