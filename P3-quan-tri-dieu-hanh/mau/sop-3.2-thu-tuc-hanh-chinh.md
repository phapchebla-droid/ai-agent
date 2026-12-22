# SOP 3.2 · THỦ TỤC HÀNH CHÍNH & GIẤY PHÉP

> ⚠️ **ĐÃ CHUYỂN SANG P5 (22/12/2026)** – làm theo `../../P5-thu-tuc-hanh-chinh/CLAUDE.md` và SOP 5.1–5.5. File này chỉ giữ làm lịch sử, không cập nhật tiếp.

Trạng thái: **KHUNG – chờ trao đổi & chạy thử** (tạo 01/12/2026). Skill: `bla-hcns-pc-quan-tri-dn` (ĐKKD, giấy phép); phối hợp `bla-hcns-pc-germany` (thủ tục Đức), `bla-hcns-pc-lao-dong` (giấy phép lao động).
Quy trình gốc: **QT.HCNS.PC.13 – Thực hiện thủ tục, hồ sơ pháp lý** (Doc `1JHSW4j1vZ1yYt25JB908k7oUykolDUc2`). Bản đồ kho chi tiết: `../set-up-agent/docs/BLA_TRI_THUC_PHAP_CHE_HCNS.md` mục 3.

> Claude chỉ **chuẩn bị**: checklist, dự thảo đơn/tờ khai/văn bản nội bộ, sắp xếp hồ sơ, theo dõi hạn. **Không** nộp trên cổng dịch vụ công, không ký số, không nhập tài khoản/mật khẩu/token, không tự nhập số CCCD/MST/BHXH – người dùng tự làm (quy tắc P3 số 3, quy tắc chung 6.2).

## 0. Nơi lưu trữ (người dùng chỉ định 01/12/2026)

| Kho | Vị trí | Vai trò |
|---|---|---|
| Tập đoàn – 00. Giấy phép hoạt động | Drive `1dJqkEALgjK8JDg1lp-XEpYTpdi8Hj1Ag` | **Kết quả đã cấp** + bộ giấy tờ nền dùng nộp kèm (Hồ sơ công ty, Hồ sơ thuê nhà, Hồ sơ năng lực pháp lý, Bản gốc, Bản công chứng) |
| Tập đoàn – 02. Hồ sơ xin giấy phép | Drive `1jCi7dC0BOdK5y-7dteN8ZJOY4metcVah` | **Hồ sơ theo từng thủ tục** (01 ĐKKD · 02 TTNN · 03 TVDH · 04 TELC · 05 Đức · 07 Hội du học · 08 Logo · 09 XKLĐ · 15 GP khác · 16 DV việc làm · 17 PCCC · 18 Phát hành CP · Xã hội hóa GD · Công đoàn · Dịch thuật) |
| BLA Academy – 00. Hồ sơ pháp lý | Drive `1JTE6bxSs3UvcvpDFveeu8tZ6RhQELR7C` | Hồ sơ pháp lý pháp nhân BLA Academy (ĐKKD, Điều lệ, chủ sở hữu hưởng lợi…) – *mật* |
| Máy – `H:\Hồ sơ giây phép 2024` | Ổ H, chỉ trên máy | **Bản làm việc** (bản soạn, bản nộp, kết quả scan) theo thủ tục |
| Sheet theo dõi | `1CF-UxyhyGA8oepZjuBo3tYMFvuG3mwqE7dQp-P94MLk` "Danh sách các hồ sơ cấp phép đang xử lý" | Sửa lần cuối 12/2024 → **cần làm mới** (xem mục C) |

Pháp nhân khác (BLA Holdings, BLA Tech, Đại học Đại Nam, BLA Germany): thư mục trong Ban Pháp chế & KSNB `1LoIEWl99je8-Cl-jDzocEVu2MGRF507A`.

## A. Danh mục thủ tục (đề xuất – chờ người dùng chốt)

| Nhóm | Thủ tục thường gặp | Cơ quan (chưa xác minh) | Kho Drive · thư mục máy |
|---|---|---|---|
| A1 Đăng ký doanh nghiệp | Thay đổi trụ sở, đại diện PL, bổ sung ngành nghề; mở/đóng/chuyển địa điểm KD, chi nhánh; cập nhật chủ sở hữu hưởng lợi; giải thể; hộ kinh doanh | Phòng ĐKKD – Sở Tài chính / Cổng ĐKDN quốc gia | 02/01 · `Đăng ký kinh doanh` |
| A2 Giáo dục – đào tạo | Cấp/điều chỉnh GP trung tâm ngoại ngữ; tạm ngừng TTNN; GP tư vấn du học (chuyển trụ sở, cơ sở mới); đề án liên kết thi TELC; xã hội hóa GD | Sở GD&ĐT | 02/02, 03, 04 · `TTNN BLA ACADEMY`, `TTNN HCM`, `GP TVDH`, `Đề án thi TELC` |
| A3 Lao động | GP lao động / xác nhận không thuộc diện cấp GPLĐ cho người nước ngoài; GP dịch vụ việc làm; GP đưa NLĐ đi làm việc ở nước ngoài; thành lập công đoàn | Sở Nội vụ (lĩnh vực LĐ) / UBND / Bộ | 02/09, 15, 16 · `Giấy phép lao động`, `Xác nhận lao động nước ngoài`, `GP xuất khẩu lao động` |
| A4 Xuất nhập cảnh | Tài khoản điện tử khai báo XNC; bảo lãnh visa/TRC cho người nước ngoài | Cục/Phòng Quản lý XNC | `Xin cấp tài khoản điện tử XNC` |
| A5 An toàn cơ sở | Thẩm duyệt, nghiệm thu PCCC; khai báo thiết bị nghiêm ngặt (thang máy); đăng ký/chuyển đường điện | Cảnh sát PCCC; Sở công thương/LĐ; điện lực | 02/17 · `PCCC`, `Khai báo sử dụng thang máy`, `Hồ sơ đăng ký điện` |
| A6 Sở hữu trí tuệ | Đăng ký/chuyển nhượng nhãn hiệu, logo; quyền tác giả | Cục SHTT; Cục Bản quyền tác giả | 02/08 · `Chuyển nhượng nhãn hiệu`, `Đăng ký quyền tác giả` |
| A7 Đầu tư ra nước ngoài | GCN đầu tư ra nước ngoài; đăng ký giao dịch ngoại hối; hợp pháp hóa / Apostille | Bộ Tài chính; NHNN; Cục Lãnh sự | 02/05 · `Hồ sơ thành lập Đức` (SOP 3.4) |
| A8 Khác | Dịch thuật – công chứng; hồ sơ vay vốn ngân hàng; Hội du học Đức | — | 02/07, Dịch thuật · `Hồ sơ vay vốn …` |

Cơ quan tiếp nhận và căn cứ pháp lý ghi **"chưa xác minh"** – tra văn bản hiện hành (sau sắp xếp bộ máy 2025) trước khi đưa vào checklist chính thức.

## B. Các bước thực hiện một thủ tục (theo lệnh)

1. **Tiếp nhận yêu cầu**: thủ tục gì, pháp nhân nào, lý do/căn cứ nội bộ (NQ/QĐ HĐQT, TB-BĐH…), hạn mong muốn.
2. **Tìm hồ sơ lần trước** cùng loại ở kho Drive và `H:\Hồ sơ giây phép 2024` → dùng làm mẫu.
3. **Lập checklist** thành phần hồ sơ + căn cứ pháp lý (ghi điều, hiệu lực; chưa tra → "chưa xác minh") + cơ quan, cách nộp (trực tuyến/trực tiếp), lệ phí (chưa xác minh), thời hạn giải quyết.
4. **Văn bản nội bộ cần có trước** (biên bản họp/NQ HĐQT, QĐ, giấy ủy quyền) → phối hợp `bla-hcns-pc-quan-tri-dn`; văn bản BĐH → SOP 3.1.
5. **Dự thảo** đơn, tờ khai, văn bản kèm theo: tạo trên Drive (Google Docs, sửa trực tiếp) trong thư mục thủ tục – **xin xác nhận trước khi tạo** (quy tắc 6.1). Các ô số CCCD/MST… để trống cho người dùng.
6. **Trình ký – ký số – nộp**: người dùng/lãnh đạo thực hiện. Claude ghi lại mã hồ sơ, ngày nộp, ngày hẹn trả.
7. **Theo dõi** đến khi có kết quả (bổ sung, sửa đổi theo yêu cầu cơ quan).
8. **Lưu kết quả**: bản scan kết quả → `00. Giấy phép hoạt động` (đúng pháp nhân); cập nhật Sheet theo dõi (mục C); nếu thay đổi thông tin pháp nhân → báo cập nhật hồ sơ năng lực, mẫu HĐ, website/HRM liên quan.
9. **Nhật ký**: `nhat-ky/YYYY-MM-DD.md`.

## C. Sổ theo dõi thủ tục & hiệu lực giấy phép (đề xuất)

Ghi trên Sheet cũ `1CF-…` (người dùng chốt 01/12/2026): tab **"Giấy phép hiệu lực 2026"** (= C2) và tab **"Hồ sơ & việc treo 2026"** (= C1 + việc treo mã H1, H2…). Hai tab 2024 giữ làm lịch sử. Ô ngày cần tính toán → ghi bằng `=DATE(y,m,d)` (ghi chuỗi dd/mm/yyyy bị hiểu sai). Cấu trúc 2 bảng:

**C1. Hồ sơ đang xử lý**: Pháp nhân · Thủ tục · Nhóm (A1–A8) · Ngày bắt đầu · Ngày nộp · Mã hồ sơ · Cơ quan · Hẹn trả · Trạng thái (Đang soạn / Chờ ký / Đã nộp / Bổ sung / Có kết quả) · Link thư mục · Ghi chú.

**C2. Giấy phép đã cấp & hiệu lực**: Pháp nhân · Tên giấy phép/GCN · Số · Ngày cấp · Cơ quan cấp · Hiệu lực đến (hoặc "Không thời hạn") · Điều kiện duy trì / báo cáo kèm theo · Link bản scan · Lần thay đổi gần nhất.

- **Nhắc hạn hiệu lực (người dùng chốt 15/12/2026)** – giấy phép hiệu lực dài nên KHÔNG quét hằng ngày, không gộp vào lượt 8h30 của 3.3:
  1. **Calendar phapche**: mỗi giấy phép/nhiệm kỳ có hạn thật → 2 sự kiện một lần, trước **6 tháng** và trước **3 tháng** (khác mốc 20/10/5/3 ngày của báo cáo định kỳ). Hạn đổi (gia hạn, bầu lại) → sửa sự kiện. Chỉ tạo khi được đồng ý.
  2. **Sheet** (trình bày lại 15/12/2026): thứ tự cột ưu tiên thông tin quan trọng – STT · Pháp nhân · Tên giấy phép · Hiệu lực đến · Còn lại (ngày) · Tình trạng · Việc cần làm | Hạng mục · Số–ngày cấp · Cơ quan cấp · Địa điểm · Bản scan | Hạn (ngày) (cột kỹ thuật cuối bảng, ghi `=DATE(y,m,d)`, "Còn lại" tính từ cột này). Tô màu: Còn lại xanh > 365 ngày, vàng ≤ 365, đỏ ≤ 90; Tình trạng xanh (còn hiệu lực/hoàn tất), vàng (tạm giữ/đã nộp/đang làm thủ tục), đỏ (không gia hạn), xám (đã hủy). **Tra cột theo tên tiêu đề, không theo chữ cái cột.**
  3. **Rà soát hàng quý** (đầu quý: 1/1, 1/4, 1/7, 1/10): liệt kê giấy phép/nhiệm kỳ có hạn rơi trong quý đó → ghi Todolist; quý không có hạn thì không báo gì.
  Phạm vi theo dõi hạn: các dòng có hạn thật (không tính "Không thời hạn"); nhiệm kỳ HĐQT & Chủ tịch HĐQT (5 năm từ 24/11/2026 → 24/11/2031; căn cứ Luật DN chưa xác minh) cũng ghi vào tab này.
- Nghĩa vụ báo cáo gắn với giấy phép → chuyển sang lịch SOP 3.3, không theo dõi trùng.

## D. Đầu ra & bảo mật
- Bảng kiểm kê, checklist, dự thảo nháp: `dau-ra/3.2/` (không đẩy GitHub).
- Không ghi vào file đẩy GitHub: vốn, tỷ lệ sở hữu, danh sách cổ đông, tên/giấy tờ cá nhân (kể cả người nước ngoài xin GPLĐ), số giấy phép gắn thông tin cá nhân.

## E. Câu hỏi cần chốt trước khi chạy thử
1. Danh mục mục A đã đủ chưa, bỏ/thêm nhóm nào? Pháp nhân nào thuộc phạm vi (chỉ Tập đoàn + BLA Academy, hay cả 6)?
2. Sổ theo dõi: làm mới Sheet cũ `1CF-…` hay tạo Sheet/tab mới?
3. Lần chạy đầu: kiểm kê kho `00. Giấy phép hoạt động` + ổ H để lập bảng C2 (giấy phép đang có, hạn hiệu lực)?
4. Bản làm việc tiếp tục để ở ổ H, hay chuyển dần lên thư mục thủ tục trên Drive (02)?
5. Có thủ tục nào đang dở cần làm ngay không (VD: giải thể BLA Holdings, chuyển địa điểm Đà Nẵng, nghiệm thu PCCC)?
6. ~~Nhắc hạn hiệu lực giấy phép~~ → đã chốt 15/12/2026: Calendar 6 tháng + 3 tháng, cột còn lại trên Sheet, rà soát hàng quý (xem mục C).
