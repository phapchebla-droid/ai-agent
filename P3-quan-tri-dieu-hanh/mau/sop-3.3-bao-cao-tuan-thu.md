# SOP 3.3 · BÁO CÁO ĐỊNH KỲ & KIỂM SOÁT TUÂN THỦ

Trạng thái: **KHUNG – chờ chạy thử** (tạo 21/11/2026). Căn cứ nội bộ: QT.HCNS.PC.12 Báo cáo định kỳ (Doc `1MZhj2DijL-j5gq3d_u9tHUCaWbbPXuuJ`), QT.HCNS.PC.14 Kiểm soát tuân thủ (mở từ Bảng tổng hợp quy trình), QĐ 230/2026/QĐ-BĐH (KTKS tháng 8/2026), TB triển khai KSCL 24/09/2025.

## A. Báo cáo định kỳ
**Bảng gốc (đã dựng 25/11/2026):** Sheet "Báo cáo định kỳ - BLA" `1ghUBKVTH53U7gWkzSsXUU3GX2fg1bTykek_kLx4rcNA`
- Tab `Danh mục báo cáo` (gid 0): 1 dòng/nghĩa vụ, mã LĐ-xx (lao động), GD-xx (giáo dục), ĐT-xx (đầu tư ra nước ngoài), PC-xx (PCCC). **Ghi theo văn bản pháp luật**; cột F "Tình trạng căn cứ" – chưa đối chiếu Công báo thì ghi "Chưa xác minh".
- Tab `Năm YYYY`: 1 dòng/kỳ nộp (báo cáo năm nộp đầu năm sau vẫn thuộc tab năm báo cáo). Cột F = hạn riêng của địa phương năm đó; cột K = thay đổi/ghi chú trong năm; cột J = link bản đã nộp. Tên báo cáo lấy bằng VLOOKUP từ Danh mục.
- Tab `TÀI KHOẢN BÁO CÁO`: **không đọc, không sửa** (có thể chứa mật khẩu).
- Tab `Lưu - …` và tab 2024/2025: lưu trữ mẫu cũ, không sửa.
- Đầu mỗi năm: nhân bản tab năm trước → đổi tên `Năm YYYY` → cập nhật hạn, xóa trạng thái/link (xin xác nhận trước khi ghi).

**Nhắc lịch (người dùng chốt 25/11/2026):** mốc **20, 10, 5, 3 ngày** trước hạn.
- Google Calendar của phapche.bla@gmail.com: sự kiện cả ngày, lặp hằng năm/quý, tiêu đề `[BC định kỳ] <mã> …`. Báo cáo **lao động (LĐ-xx) mời thêm hr@bla.vn**; còn lại chỉ phapche.
- Todolist Pháp chế (Sheet `1pZZVTGRzqW6Txwb2Y2GgtJdL_KUwuLdJMDRk0ge2Iso`, tab nhật ký đang dùng): thêm dòng ngắn `[Nhắc BC] Còn N ngày (hạn dd/mm): …` – cột B ngày nhắc, C nội dung, D "High", E "Not Started". Ghi bằng `update_values` vào đúng hàng trống kế tiếp (không dùng `append_values`: bảng bị nhận diện ở cột E nên dữ liệu bị lệch cột). **Chỉ ghi nhắc vào đúng ngày đến mốc** (người dùng chốt 27/11/2026): mỗi sáng đọc tab `Năm YYYY`, báo cáo nào hôm nay còn đúng 20/10/5/3 ngày (theo hạn sớm hơn giữa cột E và F, bỏ dòng "Đã nộp"/"Không áp dụng") thì ghi 1 dòng; **không ghi trước** nhắc cho các ngày tương lai. Chạy tự động bằng lượt quét `p3-3-3-nhac-bao-cao-dinh-ky` (8h30 hằng ngày, tạo 27/11/2026).

**LĐ-01 Báo cáo tình hình sử dụng lao động (làm lần đầu 26/11/2026):**
- **Từ 04/12/2026 nộp trên cổng mới `https://hces.vn/tinh-hinh-su-dung`** (mẫu 145: tiêu đề dòng 1–3, dữ liệu từ dòng 5, mọi cột ngày/STT/CCCD là chuỗi dd/mm/yyyy). Quy trình đầy đủ + lỗi đã gặp: skill `bla-hcns-pc-bao-cao-su-dung-ld`. Các gạch dưới đây là mô tả cổng cũ (tham khảo).
- Hà Nội nộp qua Cổng việc làm `congvieclam.hanoi.gov.vn` (mỗi MST 1 tài khoản, người dùng tự đăng nhập/nộp). Lập **riêng BLA và BLA Academy**. Đính kèm PDF bản ký, đóng dấu; ≥10 NLĐ thì Import Excel theo mẫu tải từ cổng.
- Chỉ kê khai NLĐ **đang làm việc tại thời điểm lập** (nghỉ trong kỳ thì bỏ); không kê CTV/HĐDV. Danh sách gốc = file BHXH người dùng xuất từ phần mềm BH; số HĐ, loại, thời hạn **lấy theo HRM**, lệch thì tô vàng + ghi file đối chiếu nội bộ (không đưa ghi chú nội bộ vào cột 27 của file nộp).
- Mẫu Excel: dữ liệu từ **dòng 20**, xóa dòng mẫu, không sửa dòng tiêu đề/cột; chèn dòng trước dòng "…" khi >8 người, chừa 1 dòng trống trước "…". Ngày là giá trị ngày (hiển thị dd/mm/yyyy); CCCD, mã BHXH để dạng Text. Ngày bắt đầu đóng BHXH là ngày thực tế (không ghi 01/01, 01/07 hàng loạt).
- Kỹ thuật: máy không có Python → dùng Excel qua PowerShell COM; gán số qua chuỗi (gán số trực tiếp báo lỗi ép kiểu); file .ps1 có tiếng Việt phải lưu UTF-8 **có BOM**. Bảng HĐ HRM: đọc bằng `fetch('/hrm/hrm-working-contract?page=N')` trong trang, đối chiếu tên ngay trong trình duyệt, trả kết quả ngắn (công cụ cắt kết quả ~1.000 ký tự).

**GD-xx Báo cáo hoạt động TVDH – lọc học viên bay theo cơ sở (làm lần đầu 30/11/2026):**
- Nguồn: Sheet "Danh sách HV bay" (tab `HV bay YYYY`), cột G = Cơ sở BLA, cột H = Ngày ký HĐ TVDH. Mỗi cơ sở (HN/ĐN/HCM) lập 1 báo cáo riêng.
- Quy tắc phân loại (PC chốt): **HCM** = HĐ TVDH ký với pháp nhân CN HCM (MST 0109832038-004) – mở trang 1 HĐ để kiểm tra, đối chiếu thêm DS do QL cơ sở HCM gửi; **ĐN** = địa chỉ Đà Nẵng hoặc các tỉnh quanh Đà Nẵng (Huế, Quảng Bình, Quảng Ngãi), hoặc địa điểm ký trên CRM là "BLA Đà Nẵng" (không ký HĐ riêng với pháp nhân ĐN); **HN** = còn lại. HĐ soạn nhầm Bên A nhưng đóng dấu CN HCM → tính HCM.
- **Trước khi chốt, đối chiếu DS đã báo ở kỳ trước của từng cơ sở** (VD BC 6 tháng đầu 2026 của ĐN số 0126/BC-BLADN): HV đã báo ở cơ sở nào thì giữ cơ sở đó để không báo trùng; trường hợp xung đột với pháp nhân HĐ thì ghi note cho PC.
- Tra cứu: CRM `/ctr/contracts?q=<SĐT>` (fetch trong trang) → trang `/sascontracts/<id>` có "Địa điểm ký", "Ngày ký", link file HĐ (có khi là thư mục Drive) → đọc trang 1 bằng Drive `get_file_metadata` (snippet BRIEF); bản scan không có chữ thì mở Drive viewer trên Chrome và phóng to trang 1.
- Ngày ký: lấy theo HĐ; HĐ để trống ngày → suy từ số HĐ dạng ngày (VD 23092024 → 23/09/2024); số không theo dạng ngày → lấy ngày ký HĐ (HĐ đào tạo/HĐ TVDH) lưu trên CRM. Lệch HĐ–CRM thì ghi note ô G, tô vàng để PC xem.
- HĐ TVDH ký **trước ngày cơ sở được cấp giấy phép TVDH** (HN 18/03/2024 · ĐN 03/06/2024 · HCM 21/05/2024) → tô đỏ G:H, ghi note để PC xem xét.
- HV **không phải du học** (cột "Trình độ đào tạo" = 18B / Visa lao động / Chuyển đổi bằng; loại HĐ CRM "visa 18B", "work") → tô tím G:H, note "LOẠI RA" để loại khỏi BC TVDH.
- Lọc cuối trước khi lập báo cáo (PC chốt 01–02/12/2026): loại HV kế toán ghi **"Không qua MB 999"** (cột kế toán); loại HV ký trước giấy phép (trừ trường hợp PC chốt giữ, VD đã báo ở kỳ trước); loại HV **fail** (cột Ngày bay ghi "DN từ chối nhận"…); HV chưa bay vẫn đưa vào.
- **Ghi kết quả vào một cột riêng trong tab HV bay** (năm 2026 là cột AG "Báo cáo TVDH 2026 (Có / Không – lý do)"): mỗi HV ghi "Có – BC cơ sở HN/ĐN/HCM" hoặc "Không – <lý do>" (có thể ghi nhiều lý do); tô xanh (Có) / đỏ nhạt (Không) bằng định dạng có điều kiện. Kỳ sau xem cột này để biết HV đã báo hay chưa, vì sao không báo.
- Cơ sở ĐN dùng **mẫu riêng của Sở GDĐT Đà Nẵng** (báo cáo + Mẫu 01–04, danh sách HV là Mẫu 03 dạng Sheet) – lấy theo báo cáo kỳ trước của ĐN, không dùng Mẫu 08/11 chung.
- **Cơ sở HCM phải nhập thêm lên hệ thống** Quản lý ngoài công lập HCM (`quanlyncl.hcm.edu.vn/hoc-sinh-du-hoc.html`, người dùng đã đăng nhập sẵn trên Chrome): chuẩn bị trước trong tab HV bay các cột "Hộ chiếu" (PC tự điền), "Ngày sinh (dd/MM/yyyy)", "Số CCCD" (lấy từ CTR); rồi lập file import theo mẫu hệ thống: "Mã hệ thống" để trống (hệ thống tự cấp), bỏ 2 dòng mẫu đã có sẵn; du học nghề = **Cao đẳng**; địa chỉ thường trú = tỉnh/thành; địa chỉ trường = cột Thành phố; năm tốt nghiệp = năm ngày kết thúc; trạng thái "Đang du học"; ngày, CCCD, hộ chiếu, **STT** để dạng chữ (STT dạng số → hệ thống báo "Internal server error").
  - Lỗi đã biết: Trình độ **"Đại học" làm hệ thống lỗi** khi import → HV hệ Đại học thêm tay bằng nút "Thêm mới" (form có thêm ô Ngành học).
  - Thao tác: hộp thoại Import Excel › Chọn file › **Tải lên** (chỉ xem trước, kiểm tra từng dòng) › **Cập nhật dữ liệu** (ghi thật – chỉ bấm khi PC đồng ý). Công cụ Chrome không chạm được ô chọn file trong hộp thoại (nằm trong khung con): mở trực tiếp `https://quanlyncl.hcm.edu.vn/ThongTinHocSinhDuHoc/ImportExcelView` trong tab riêng rồi dùng công cụ upload file.
  - Dữ liệu CCCD/hộ chiếu/ngày sinh là mật: không ghi vào file đẩy GitHub; Sheet HV bay đang bật chia sẻ bằng liên kết (đã báo PC).

1. Mỗi lần rà soát: đối chiếu quy định mới (thay đổi bộ máy, nghị định thay thế) → trình người dùng danh sách thay đổi → ghi khi được đồng ý.
2. Mỗi kỳ: checklist số liệu cần lấy → dự thảo báo cáo → người dùng nộp → cập nhật trạng thái, ngày nộp, link trong tab năm.

## B. Kiểm soát tuân thủ (KTKS)
| Bước | Nội dung |
|---|---|
| 1. Kế hoạch | Phạm vi (phòng/quy trình/giấy phép), tiêu chí (quy trình đã ban hành, văn bản 00C còn hiệu lực, điều kiện giấy phép), thời gian, thành phần đoàn |
| 2. Chọn mẫu | Cỡ mẫu, cách chọn (ngẫu nhiên / rủi ro cao), nguồn dữ liệu (ERP CTR/HRM, Drive, CRM) |
| 3. Đối chiếu | Bảng: Điểm kiểm soát · Yêu cầu · Bằng chứng · Kết quả (Đạt / Không đạt / Chưa đủ bằng chứng) |
| 4. Phát hiện & kiến nghị | Mức Đỏ/Vàng/Xanh · Nguyên nhân · Kiến nghị · Người chịu trách nhiệm · Hạn khắc phục |
| 5. Theo dõi khắc phục | Bảng theo dõi đến khi đóng phát hiện |

Lưu hồ sơ: thư mục `07. Kiểm soát tuân thủ` `1eQB7H8-cUeHilmgrpIx_4LhN0Dxxrfqk` (tạo file → xin xác nhận).

## C. Ứng viên KTKS đầu tiên (từ bản đồ tri thức mục 8)
Số hiệu văn bản song song · trạng thái hiệu lực trong 00C · quy trình chưa có link (QT.TS.02, CRM.06, ADM.07) · tên file quy trình lệch mã · Sheet giấy phép chưa cập nhật từ 12/2024.
