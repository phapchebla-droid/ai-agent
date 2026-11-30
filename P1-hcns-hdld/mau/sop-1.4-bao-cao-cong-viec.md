# SOP 1.4 – Báo cáo công việc Pháp chế (tuần & tháng)

> Trạng thái: **KHUNG – chờ trao đổi, chưa chạy thử** (dựng 30/11/2026). Chưa được ghi vào Sheet/Canva khi người dùng chưa duyệt từng lần.
> Vai trò Claude: trợ lý tổng hợp – soạn nháp phần **B. BAN PHÁP CHẾ VÀ KIỂM SOÁT NỘI BỘ** từ nhật ký các nhánh, trình người dùng duyệt rồi mới ghi.

## 1. Hai loại báo cáo

| Loại | Người nhận | Hạn | Nơi làm | Phần Pháp chế làm |
|---|---|---|---|---|
| Tuần | TP HCNS | **Trước 12h trưa thứ Bảy** hằng tuần | Google Sheet "1. Báo cáo kết quả hoạt động tuần_Phòng HCNS" – ID `1OOtrRnT9dmaZdjEsYeYxu0ZWClWlaXIz9_XzVxKhTW4` | Mục **B. BAN PHÁP CHẾ VÀ KIỂM SOÁT NỘI BỘ** + (nếu có) **II. ĐỀ XUẤT/KIẾN NGHỊ** |
| Tháng | TP HCNS → Ban Lãnh đạo | **Thứ Ba của tuần đầu tiên tháng sau** | Canva – mỗi tháng TP HCNS gửi link mới. Mẫu tham khảo T10/2026: https://www.canva.com/design/DAHcEvxtlw4/07bHVPc1fgxMFHpz-xg6RQ/edit | Các trang phần Pháp chế |

## 2. Báo cáo tuần – cấu trúc Sheet

- Mỗi tuần **1 tab**, tên dạng `dd/mm/yyyy - dd/mm/yyyy` (thứ Hai – thứ Bảy, VD `24/11/2026 - 28/11/2026`). Tab mới thường nhân bản từ tuần trước.
- Dòng 1: tiêu đề; dòng 2: `(Thời gian từ: dd/mm/yyyy-dd/mm/yyyy)`.
- Cột: A `STT` · B `HẠNG MỤC CÔNG VIỆC` · C `TÌNH TRẠNG` (`Hoàn thành` / `Đang thực hiện`) · D `DIỄN GIẢI HIỆN TRẠNG, KẾT QUẢ` · E `DEADLINE HOÀN THÀNH` (ngày hoặc `Hàng ngày`) · F `GHI CHÚ`.
- Phần **A. BAN NHÂN SỰ** do HCNS điền → Claude **không sửa**.
- Phần **B** gồm các hạng mục cố định (giữ lại mỗi tuần, cập nhật số liệu) và hạng mục phát sinh:

| Nhóm | Hạng mục mẫu (theo tuần 24–28/11/2026) | Nguồn số liệu để Claude tổng hợp |
|---|---|---|
| Cố định | Về Hợp đồng Học viên | Nhật ký P2 · 2.1 (lượt duyệt HĐ CTR), trao đổi trong tuần |
| Cố định | BLA Wiki – "Các tin tức, thông báo mới: N" | Bài đăng HRM tin tức/thông báo trong tuần (nhật ký P3 · 3.1, cột M sổ 00C) |
| Cố định | Hợp đồng lao động | Nhật ký P1 · 1.1 (nhân sự mới), 1.2 (tái ký), Todolist |
| Cố định | Ban hành các văn bản thông báo, quyết định – "N VB; đang trình ký: N" | Sổ 00C (số dòng trong tuần theo trạng thái) |
| Cố định | Hoạt động quản lý dấu công ty | Giữ nguyên |
| Cố định | Hợp đồng: Duyệt, đóng dấu các HĐ, giấy tờ cho học viên | Giữ nguyên, bổ sung loại giấy tờ nếu có |
| Cố định | Thực hiện các báo cáo định kỳ | Nhật ký P3 · 3.3 |
| Theo dự án | BLA Academy, Chuyển cổ phần BLA Ger, Giải thể AEC, Bảo hộ SHTT, Bổ sung ngành nghề, Xây dựng AI Agent… | Nhật ký P3 · 3.4 / P3; người dùng bổ sung |
| Phát sinh | Các HĐ kinh tế soạn/rà trong tuần (đại lý tuyển sinh, dịch vụ, sửa chữa…) | Nhật ký P2 · 2.2, 2.3 |

### Nguồn chính: Todolist của Pháp chế (người dùng chốt 30/11/2026)
Người dùng ghi hầu hết công việc tuần/tháng vào Todolist → đây là **nguồn căn cứ chính**; nhật ký `nhat-ky/` các nhánh là nguồn bổ sung cho phần Claude cùng làm.
- Sheet `1pZZVTGRzqW6Txwb2Y2GgtJdL_KUwuLdJMDRk0ge2Iso`, tab sheetId `1882124751` (tên hiện tại `T11/2026` – là danh sách chạy liên tục từ 29/12/2025, không phải chỉ tháng 11). Tab `CV thường xuyên`, `Công việc đang thực hiện` để đối chiếu hạng mục cố định.
- Dòng 1–5 là tiêu đề/thống kê, dữ liệu từ dòng 6. Cột: B `Ngày` · C `Mô tả công việc` · D `Ưu tiên` · E `Trạng thái` (`Completed` / `In Progress` / `Not Started` / `AI đã làm - chờ kiểm tra`).
- **Cột B chỉ ghi ngày ở dòng đầu của mỗi ngày** → các dòng trống B phía dưới thuộc ngày gần nhất phía trên. Lọc kỳ báo cáo theo ngày này (tuần: thứ Hai – thứ Bảy).
- Khối do người dùng ghi nằm trên; khối dòng AI (bắt đầu `[1.1]`, `[1.2]`, `[Nhắc BC]`, `[Nhắc lịch]`…) nằm dưới, sau vài dòng trống – đọc cả hai khối, nhưng dòng `[Nhắc …]` chỉ là nhắc việc, không tính là việc đã làm.
- Quy đổi trạng thái: `Completed` → **Hoàn thành**; `In Progress`, `AI đã làm - chờ kiểm tra` → **Đang thực hiện**; `Not Started`/trống → việc mới giao, đưa vào nếu là hạng mục đáng báo (VD báo cáo định kỳ, dự án) với trạng thái **Đang thực hiện**, còn lại hỏi người dùng.
- Gom các dòng lẻ thành hạng mục của mục B (VD nhiều dòng "hđlđ …" → "Hợp đồng lao động: soạn/tái ký N HĐ"; nhiều "thông báo…/qđ…" → "Ban hành văn bản: N VB"). Bỏ link, tên người, số tiền khi chép sang báo cáo.

**Nguyên tắc viết**: ngắn, đúng giọng các tuần trước; chỉ ghi số lượng + loại việc, **không** ghi tên/lương nhân sự, mức phí, tỷ lệ vốn chi tiết (báo cáo gửi nhiều người xem). Việc đã xong ở tuần trước và không phát sinh thêm → bỏ khỏi tuần này; việc "Đang thực hiện" → giữ, cập nhật diễn giải.

## 3. Quy trình tuần (đề xuất – chờ chốt)

| Bước | Khi nào | Việc | Ghi dữ liệu? |
|---|---|---|---|
| 1. Thu thập | Thứ Sáu chiều / sáng thứ Bảy | Đọc **Todolist** (các dòng thuộc tuần), rồi `nhat-ky/` của P1, P2, P3, sổ 00C, và tab tuần trước của Sheet báo cáo (để giữ hạng mục cố định / việc còn đang làm) | Không |
| 2. Soạn nháp | Ngay sau bước 1 | Lập bảng nháp mục B (giữ STT, cột A–F) + danh sách "việc tuần trước còn đang làm – cần người dùng cập nhật" | Không – trình trong chat |
| 3. Người dùng bổ sung | — | Người dùng thêm việc ngoài hệ thống (gọi điện, gặp đối tác, việc BLĐ giao miệng…) và sửa câu chữ | — |
| 4. Ghi Sheet | Khi người dùng đồng ý rõ ràng | Ghi vào mục B của tab tuần hiện tại (tab do ai tạo: **chờ chốt**). Chỉ ghi vùng mục B và Đề xuất/Kiến nghị | Có – xác nhận từng lần |
| 5. Nhật ký | Sau khi ghi | Ghi `nhat-ky/YYYY-MM-DD.md`: tab, dòng đã ghi | — |

## 4. Báo cáo tháng – Canva (chờ trao đổi)

- Mỗi tháng TP HCNS gửi link Canva → người dùng chuyển cho Claude.
- **Cách trình bày (người dùng chốt 30/11/2026)**: tổng quan – số liệu – thống kê theo mảng; **không** kể chi tiết từng việc, từng trường hợp cá biệt, không nêu tên người.
- Bố cục bản T11/2026 (`BC P.HCNS T11.2026`, 11 trang) – các trang Pháp chế:

| Trang | Nội dung | Ai làm |
|---|---|---|
| 3 | 1. Tổng quan – dòng 9 "Công tác pháp chế" = số VB ban hành 3 tháng | Người dùng cập nhật số |
| 6 | 4.1 Công tác quản lý – ban hành văn bản (biểu đồ cột 3 tháng) | Người dùng cập nhật số |
| 7 | 4.2 Công tác pháp chế khác – bảng `STT · Một số công tác nổi bật · Kết quả/Khối lượng` (~7 dòng, kết quả ghi % hoặc số lượng) | Claude soạn |
| 9 | 6. Todo list tháng này & kế hoạch tháng sau – bảng chung cả phòng; Pháp chế điền Trạng thái + Tỉ lệ cho các dòng pháp chế của tháng này và thêm dòng pháp chế vào kế hoạch tháng sau | Claude soạn, không sửa dòng của HCNS |

- Đọc Canva: kết nối Canva API không có quyền với design của TP → đọc qua **Claude in Chrome** (phiên đăng nhập của người dùng), `get_page_text` sau khi cuộn tới trang cần đọc.
- Nội dung dự kiến: từ Todolist cả tháng + tổng hợp 4–5 báo cáo tuần trong tháng (mục B) → nhóm theo mảng (HĐ học viên, HĐ kinh tế, HĐLĐ & nhân sự, văn bản điều hành, pháp lý doanh nghiệp/dự án, báo cáo định kỳ), kèm số liệu cả tháng.
- Cách làm: Claude soạn nội dung chữ cho từng trang Pháp chế (theo bố cục bản tháng trước) → người dùng duyệt → Claude sửa trực tiếp trên Canva (nếu kết nối có quyền) hoặc người dùng dán.
- Sửa trên Canva: chỉ khi người dùng duyệt nội dung; thao tác qua Chrome.

## 5. Việc cần trao đổi trước khi chạy thử

1. Tab tuần mới: HCNS tạo sẵn hay Claude nhân bản từ tuần trước?
2. Có đặt lịch tự động soạn nháp (VD 9h sáng thứ Bảy, hoặc chiều thứ Sáu) không? Chỉ soạn nháp + nhắc, không tự ghi Sheet.
3. (Đã chốt 30/11/2026: hạn thứ Ba tuần đầu tháng sau; trình bày tổng quan.)
4. Các hạng mục cố định trong mục B có giữ đúng như bảng mục 2 không.

## 6. Mẹo thao tác bảng Canva qua Chrome (rút ra 30/11/2026)
- Nhấp đúp vào ô → `Ctrl+A` → gõ để thay chữ; **`Tab`** để lưu và sang ô kế (thứ tự trái→phải, hết dòng xuống dòng sau). `Tab` ở ô cuối bảng **thêm dòng mới**.
- **Không dùng `Esc` để thoát ô** – Esc hủy nội dung vừa gõ. Lưu bằng `Tab` hoặc nhấp ra ngoài.
- Không bấm phím căn lề (`Ctrl+Shift+C/L`) sau `Ctrl+A` – sẽ áp cho **cả bảng**. Muốn căn 1 ô: nhấp đúp ô rồi bấm phím căn lề ngay (không Ctrl+A).
- Ô trống mặc định chữ thường, căn trái → sau khi gõ cần `Ctrl+B` và căn giữa cho khớp ô bên cạnh.
- Ô hẹp: viết ngắn để vừa 1–2 dòng; chiều cao dòng không tự giãn hết, chữ dài bị che.
- Số HĐLĐ & hồ sơ nhân sự: đếm file tạo trong tháng ở Drive `07. HỢP ĐỒNG LAO ĐỘNG` (`createdTime`, bỏ mẫu trống, bản scan trùng, file HĐ kinh tế lưu nhầm) – chính xác hơn Todolist.
