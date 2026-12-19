# SOP 1.5 – Soạn HĐLĐ / HĐDV không theo mẫu

> Trạng thái: **ĐÃ CHỐT QUY TRÌNH – chờ chạy thử lần đầu** (dựng 04/12/2026; PC chốt 4 điểm cùng ngày).
> Kích hoạt: **chỉ khi được giao** (theo lệnh) – không quét, không đặt lịch.
> Skill dùng: `bla-hcns-pc-lao-dong` (kiến thức HĐLĐ chung); khi cần rà rủi ro sâu → `bla-hcns-pc-tham-dinh-hd`.

## 1. Mục tiêu
Một số người lao động có thỏa thuận riêng nên HĐ không dùng được mẫu chuẩn của luồng 1.1/1.2 (VD: HĐLĐ có điều khoản lương/thưởng/thời giờ làm việc đặc thù, HĐ dịch vụ với chuyên gia/cộng tác viên có phạm vi, phí, nghiệm thu riêng). Claude soạn HĐ theo đúng thỏa thuận, **lưu trong thư mục của nhân sự đó** và tạo HĐ điện tử trên HRM.

## 2. Đầu vào (người giao cung cấp)

| Thông tin | Bắt buộc | Ghi chú |
|---|---|---|
| Họ tên / Mã NV | Có | Tra HRM để lấy phòng ban, chức danh, pháp nhân ký (BLA / BLA Academy) |
| Loại HĐ | Có | HĐLĐ (thử việc / XĐTH / KXĐTH) hoặc HĐ dịch vụ |
| Nội dung thỏa thuận riêng | Có | Công việc/phạm vi, thời hạn, lương/phí, cách trả, thời giờ làm việc, địa điểm, điều khoản đặc biệt |
| Tài liệu kèm theo | Không | Email/tin nhắn thỏa thuận, bản HĐ cũ, đề xuất của phòng ban |

Thiếu thông tin bắt buộc → hỏi một lần, dạng bảng. Đủ thông tin → làm luôn tới hết bước 6, không trình phương án trước.

## 3. Các bước

| Bước | Việc |
|---|---|
| 1. Tra cứu | Tra HRM (`/hrm/employees?status=active`): mã NV, phòng ban cấp 1, chức danh, HĐ đang có. Xác định số lần HĐ theo loại và pháp nhân (để đặt tên file) |
| 2. Chọn khung | Lấy mẫu gần nhất trong `00. Mẫu Hợp đồng, Cam kết` (`1PdZHxQESOAVOd1GznM3hV0pTjlxAj5Vo`) làm khung (thông tin các bên, điều khoản chung). Phần thỏa thuận riêng: tra **kho điều khoản** `mau/kho-dieu-khoan-dac-thu.md` trước, có điều khoản phù hợp thì dùng lại, không có thì soạn mới |
| 3. Rà pháp lý | HĐLĐ: đủ nội dung bắt buộc tại Điều 21 BLLĐ 2019. HĐDV: theo Điều 513–521 BLDS 2015. **Cảnh báo HĐDV "trá hình"**: có việc làm, trả công và chịu quản lý, điều hành thì vẫn bị coi là HĐLĐ (khoản 1 Điều 13 BLLĐ 2019) → rủi ro BHXH, thuế TNCN. Điều khoản trái luật/dưới mức luật cho NLĐ → vẫn soạn theo thỏa thuận nhưng **ghi rõ cảnh báo** khi báo cáo, không tự đổi thỏa thuận |
| 4. Tạo file | **Khung là HĐ của người khác** (không phải mẫu trống) → nhân bản rồi thay toàn bộ thông tin cá nhân, **xóa mọi hình ảnh trong thân văn bản** (HĐ cũ thường dán kèm ảnh CCCD/chữ ký ở cuối – gặp 04/12/2026; kiểm tra bằng `read_doc`, chỉ giữ logo đầu trang) và rà các chỗ sót của HĐ gốc (VD "thưởng", "hiệu quả chuyển đổi", dẫn chiếu sai số điều). Tạo Google Docs **trực tiếp trên Drive** (không dựng Word rồi tải lên) trong `01. Bản soạn thảo` › phòng ban › `[Mã NV] [Họ và tên]`. Chưa có thư mục nhân sự → tạo theo chuẩn mục 3.3 skill lao động. Kèm phụ lục lương / CKBM nếu thỏa thuận có. Bảng ký mọi văn bản: **cá nhân bên trái, công ty bên phải** (skill lao động mục 2.4) – khung cũ đặt ngược thì đổi lại |
| 5. HĐ điện tử HRM | Tạo mới HĐ trên HRM như SOP 1.1 mục "Tạo mới HĐ": Mã HĐ = số HĐ trên file; Ngày ký = ngày bắt đầu; Trạng thái `Chờ ký / Chờ duyệt`; Loại HĐ, thời hạn, ngày bắt đầu/kết thúc theo HĐ (ngày kết thúc **làm tròn tháng** theo SOP 1.2 mục 5a, trừ thử việc hoặc khi thỏa thuận riêng ghi ngày cụ thể); lương/phí theo thỏa thuận (gán cả ô lương ẩn của form `hrm-working-contract-store`, xem SOP 1.1 mục lỗi ô lương); Link scan = **thư mục SCAN của nhân sự** trong `02. Bản scan lưu trữ` › phòng ban › `[Mã NV] [Họ tên]` (chưa có → để trống, ghi chú "chờ thư mục scan"); Ghi chú = "AI tạo (luồng 1.5 – HĐ không theo mẫu). Pháp nhân: … Thư mục hồ sơ: <link soạn thảo>". Tạo xong mở `/hrm-working-contract/<id>` kiểm tra |
| 6. Báo cáo & kho | Báo trong chat: link file, mã HĐ điện tử, các điều khoản khác mẫu, cảnh báo pháp lý (nếu có). Ghi `nhat-ky/YYYY-MM-DD.md`. Điều khoản mới soạn có thể dùng lại → thêm vào kho điều khoản (đã bỏ tên người, số tiền) |

**Làm đủ các bước như luồng 1.1** (skill `bla-hcns-pc-nhan-su-moi`, PC chốt 11/12/2026 – không coi 1.5 là trường hợp đặc biệt nữa): ngoài HĐ + HĐ điện tử còn phải **tạo Lương** trên HRM (cơ bản = lương/phí theo HĐ, hiệu lực = ngày bắt đầu), **điền đủ hồ sơ HRM trên trang `/hrm-employees/<id>/edit`** theo bảng SOP 1.1 mục 2b + người thân ở `/profile` (lấy từ HĐ/Form, thiếu thì ghi "Cần HCNS"), tạo **thư mục scan** và **ghi Todolist** ngắn gọn 2 dòng theo quy tắc 6.6 (`[1.5] … – Họ tên – Phòng – Mã NV – thời hạn, mức phí/lương – link thư mục` + `Cần HCNS: …`), trạng thái `AI đã làm - chờ kiểm tra`. Khi PC báo **đã ký** → chuyển HĐ điện tử sang `Đang hiệu lực`.
**Không tự nhập**: số CCCD/hộ chiếu, MST cá nhân, số sổ BHXH, số tài khoản ngân hàng → để trống cho HCNS điền.

## 4. Đầu ra
- File Google Docs trong thư mục soạn thảo của nhân sự, tên theo chuẩn mục 3.3 skill lao động (không đuôi .pdf), VD `HĐLĐ lần 2 - Nguyễn Văn A`, `HĐDV lần 1 (BLA Academy) - Nguyễn Văn A`.
- HĐ điện tử trên HRM, trạng thái `Chờ ký / Chờ duyệt` (PC báo đã ký → `Đang hiệu lực`); Lương trên HRM; thư mục scan; dòng Todolist.
- Báo cáo trong chat + nhật ký; kho điều khoản được bổ sung (nếu có điều khoản mới).

## 5. Ủy quyền (PC chốt 04/12/2026)
Ngoại lệ cho quy tắc 6.1 "Xác nhận trước khi ghi" của `../../CLAUDE.md`, **chỉ trong luồng 1.5 và chỉ khi PC giao việc**:
- Được làm luôn, không trình phương án trước: tạo thư mục nhân sự, tạo file HĐ (và phụ lục/CKBM kèm theo) trong `01. Bản soạn thảo`; tạo HĐ điện tử, Lương, cập nhật hồ sơ/người thân trên HRM; tạo thư mục scan; ghi Todolist; ghi kho điều khoản.
- Giữ nguyên quy tắc 6.2–6.5: không gõ số giấy tờ/MST/BHXH/STK; không xóa; dữ liệu mật; HRM–Sheet lệch thì báo.
- Không sửa file mẫu gốc; không đổi nội dung thỏa thuận đã chốt giữa công ty và NLĐ – chỉ cảnh báo.
- Thao tác ngoài các bước trên (sửa HĐ cũ đã ký, đổi phòng ban/kiểu NV…) → hỏi trước.
