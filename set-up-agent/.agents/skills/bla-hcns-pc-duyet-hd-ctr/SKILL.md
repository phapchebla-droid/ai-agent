---
name: bla-hcns-pc-duyet-hd-ctr
description: >-
  Rà soát (duyệt) hợp đồng học viên trên ERP CTR của BLA (tiengduc.bla.vn/ctr) ở bước
  "Chờ pháp chế rà": quét hàng đợi, đối chiếu gói/chính sách, giá & mã ưu đãi, lộ trình thu,
  thông tin học viên/phụ huynh với ảnh CCCD, rồi lập bảng đề xuất "Đã rà" / "Trả lại" kèm ghi chú.
  Dùng khi người dùng nói "quét 2.1", "duyệt HĐ CTR", "rà HĐ học viên", "xem hàng đợi pháp chế".
---

# KỸ NĂNG: RÀ SOÁT HĐ HỌC VIÊN TRÊN ERP CTR (SESSION P2 · 2.1)

SOP chi tiết và ghi chú kỹ thuật: `P2-hop-dong-doi-tac/mau/sop-2.1-duyet-hd-hoc-vien-ctr.md`. Quy tắc nhánh: `P2-hop-dong-doi-tac/CLAUDE.md`.

## 0. Quyền hạn (bắt buộc – người dùng chốt 26/11/2026)
| Được tự làm | Chưa được tự làm |
|---|---|
| Mở CTR (Claude in Chrome, phiên đăng nhập của người dùng), đọc hàng đợi, mở từng HĐ, bấm "In" để đọc PDF, mở các mục thu gọn | **"Trả lại"** → chỉ đề xuất kèm câu ghi chú; người dùng tự bấm hoặc cho phép theo lượt |
| **Bấm "Đã rà"** cho HĐ **đạt toàn bộ checklist** (không có điểm nào "Cần PC xem", không có điều khoản sửa tay) | HĐ "Cần PC xem" → không bấm gì |
| Lập bảng kết quả, ghi `P2-hop-dong-doi-tac/nhat-ky/YYYY-MM-DD.md` | Sửa HĐ, sửa khoản thu, lập phụ lục, Xác thực, Tải file, Gắn tài khoản, sửa chính sách/mã giảm giá, mọi thao tác ghi khác |

- **Giai đoạn chạy thử** (lượt đầu, 3–5 HĐ): vẫn trình bảng trước, người dùng xác nhận rồi mới bấm "Đã rà" – để kiểm tra checklist và ghi lại vị trí nút. Chạy thử đạt và người dùng xác nhận → từ lượt sau tự bấm "Đã rà" cho HĐ đạt, báo cáo sau.
- Còn nghi ngờ bất kỳ điểm nào → không bấm "Đã rà", xếp "Cần PC xem".

## 1. Bản đồ CTR
| Trang | URL | Dùng để |
|---|---|---|
| Hàng đợi pháp chế | `/ctr/work-queue/legal` | HĐ đã được Admin TS xác thực, chờ PC rà |
| Pháp chế trả lại | `/ctr/work-queue/legal-fix` | HĐ PC đã trả, chờ Admin TS sửa → theo dõi tồn |
| Chờ xác thực | `/ctr/work-queue/verify` | Chỉ xem (việc của Admin TS) |
| Danh sách HĐ | `/ctr/contracts` | Lọc trạng thái "Chờ phê duyệt", pháp nhân, kiểu HĐ |
| Chi tiết HĐ | `/sascontracts/{id}` (mở từ số HĐ, mở tab mới) | Nội dung rà |
| Chính sách hợp đồng | `/ctr/policies` (neo `#code-<MÃ GÓI>`) | Giá gốc, đợt thu, pháp nhân, mẫu Word của từng gói |
| Khuyến mại | `/ctr/promotions` | Mã giảm giá: số tiền, gói áp dụng, thời hạn, số lượt, văn bản căn cứ |
| Hướng dẫn | `/ctr/user-guide` | Quy trình chính thức của CTR |

Luồng: Mới → (Admin TS Xác thực) → **Chờ phê duyệt / Chờ pháp chế rà** → PC "Đã rà" → Đã duyệt, chờ ký → Đang hiệu lực. PC "Trả lại" (ghi chú bắt buộc) → Admin TS sửa (sai tiền/lịch thu thì lập phụ lục) → "Gửi rà lại".

**Đẩy lại HĐ đã "Đã rà" (trạng thái Đã duyệt) về Admin TS** (cách người dùng hướng dẫn 02/12/2026): trang HĐ › nút "Thao tác khác" (⋯) › **Chọn lại chính sách** (mở `/sascontracts/{id}/edit#change-package`) → giữ nguyên gói, mã ưu đãi, khóa học đã tick → nhập lý do (VD "trả lại admin sửa") → bấm **Chọn lại gói**. HĐ về **Mới** (Chờ xác thực); khoản phải thu chưa thu bị xoá, khoản đã thu giữ nguyên. Chỉ làm khi người dùng yêu cầu trong lượt đó.

Trên trang chi tiết HĐ, các mục thu gọn đọc được bằng `read_page`/`find` mà không cần bấm: **Chính sách đã chụp** (gói, phiên bản chính sách, giá gói, mã ưu đãi, giá trị HĐ, bảng đợt thu), **Xác thực, duyệt và phụ lục**, **Thông tin phụ huynh**, **Ảnh căn cước** (4 ô: HV trước/sau, PH trước/sau), **Lịch sử** (ghi chú, ví dụ kế toán đã nhập khoản thu).

## 2. Quy trình mỗi lượt
1. Lấy ngữ cảnh tab Chrome, mở tab mới tới `/ctr/work-queue/legal`. Hàng đợi trống → báo người dùng, liệt kê tồn ở `legal-fix` (số HĐ, ghi chú, ngày trả), dừng.
2. Đọc trước `/ctr/policies` và `/ctr/promotions` (một lần mỗi lượt) để có bảng gói & mã đang áp dụng **tại ngày tạo HĐ**.
3. Với từng HĐ trong hàng đợi: mở chi tiết, chạy checklist mục 3 **theo đúng thứ tự**; khi cần đọc toàn văn thì bấm "In" để xem PDF.
4. HĐ đạt toàn bộ → bấm "Đã rà" (giai đoạn chạy thử: trình bảng, chờ người dùng xác nhận trước). HĐ lỗi → đề xuất "Trả lại" kèm câu ghi chú, không bấm. HĐ "Cần PC xem" → không bấm.
5. Trả lại: chỉ bấm khi người dùng cho phép trong lượt đó, ghi đúng câu ghi chú đã duyệt. Tránh hộp thoại xác nhận của trình duyệt (cảnh báo người dùng trước nếu có).
6. Ghi nhật ký `nhat-ky/YYYY-MM-DD.md`: số HĐ, kết luận, lý do, việc tồn. Đóng tab đã mở.

## 3. Checklist (thứ tự ưu tiên do người dùng chốt 25/11/2026)
| # | Điểm kiểm tra | Cách kiểm | Không đạt → |
|---|---|---|---|
| 1 | **Gói / chính sách đúng chưa** (quan trọng nhất) | So ghi chú/khóa học thực tế, giá trị HĐ với mã gói trong "Chính sách đã chụp". Lỗi hay gặp: ghi chú chỉ học A1 nhưng chọn gói lộ trình trọn gói (ĐT.TG…) → phải chọn gói tiếng Đức A1 tương ứng; online/offline nhầm nhau; gói đã tắt | Trả lại: "Chọn lại gói chính sách: … (đúng: <mã gói>)" |
| 2 | Giá & mã ưu đãi | Giá gói = giá trong chính sách phiên bản đã chụp; mã ưu đãi đúng gói, **còn hạn tại ngày tạo HĐ**, còn lượt, có văn bản căn cứ; giá trị HĐ = giá gói − ưu đãi. **Không cộng dồn**: mỗi HĐ tối đa 1 mã/ưu đãi; từ 2 ưu đãi trở lên → Trả lại (người dùng chốt 26/11/2026). Có ưu đãi đang chạy cho gói mà HĐ không áp (hoặc ngược lại) → ghi rõ | Trả lại: "Sửa chính sách/ưu đãi: …" |
| 3 | Lộ trình thanh toán | Số đợt, số tiền, hạn khớp chính sách; tổng các đợt = giá trị HĐ; đối chiếu số đã thu, ghi chú kế toán ở Lịch sử | Trả lại (Admin TS lập phụ lục nếu sai tiền/lịch thu) |
| 4 | Thông tin học viên | Họ tên, ngày sinh, số CCCD, ngày cấp, nơi cấp, giới tính, quê quán, địa chỉ khớp ảnh CCCD; ngày cấp/ngày sinh bất thường | Trả lại, nêu trường sai |
| 5 | Phụ huynh / người đại diện | HV dưới 18 tuổi → bắt buộc có thông tin phụ huynh khớp CCCD phụ huynh; phụ huynh ký → đủ 4 ảnh căn cước | Trả lại, nêu trường thiếu |
| 6 | Pháp nhân & mẫu | Pháp nhân ký đúng pháp nhân của gói (đào tạo thường là BLA Academy; tư vấn du học thường là Tập đoàn) — luôn đối chiếu chính sách, không suy đoán | Trả lại "Sai pháp nhân/mẫu" |
| 7 | Điều khoản sửa tay, cam kết ngoài mẫu | Khi đọc PDF: cam kết thành phố, đơn hàng, visa, miễn CMTC… | **Trả lại + báo người dùng** (rủi ro tư vấn sai) |
| 8 | Ngày ký, hiệu lực, địa điểm ký | Ngày ký hợp lý (không trước ngày tạo quá xa, không kiểu 01/01/2001) | Ghi chú / Trả lại |

Ngoài checklist hoặc không chắc → xếp "Cần PC xem", không tự kết luận.

## 4. Đầu ra
Bảng trong chat:

| Số HĐ | Gói (mã) | Kết luận | Điểm lỗi (#) | Ghi chú trả lại đề xuất |
|---|---|---|---|---|
| … | … | Đã rà / Trả lại / Cần PC xem | … | câu ngắn, cụ thể, Admin TS sửa được ngay |

Kèm mục "Tồn ở Pháp chế trả lại" và "Điểm lạ ngoài hàng đợi" (nếu thấy khi lướt).

## 5. Bảo mật
- Thông tin học viên/phụ huynh (tên, SĐT, CCCD, địa chỉ), giá trị HĐ, mức phí là **mật**: chỉ hiển thị trong chat khi cần, không ghi vào URL, không đưa ra dịch vụ ngoài. Nhật ký ở `nhat-ky/` (không đẩy GitHub), chỉ ghi số HĐ.
- Không chép giá gói, mã ưu đãi vào skill/SOP: luôn đọc trực tiếp từ CTR mỗi lượt (giá đổi theo tháng).
- Không nhập số CCCD, số tài khoản; không xử lý "Lệch đối soát" (việc của Kế toán); không tạo/sửa HĐ thay Admin TS.
