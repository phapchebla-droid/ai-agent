# SOP 5.4 · SỔ GIẤY PHÉP & HIỆU LỰC

Trạng thái: **KHUNG** (22/12/2026) – kế thừa nguyên SOP 3.2 mục C (người dùng chốt 01/12 và 15/12/2026). Agent: tổng.

## Sheet theo dõi
`1CF-UxyhyGA8oepZjuBo3tYMFvuG3mwqE7dQp-P94MLk` – tab **"Giấy phép hiệu lực 2026"** và **"Hồ sơ & việc treo 2026"** (việc treo mã H1, H2…); hai tab 2024 giữ làm lịch sử.
- Ô ngày cần tính → ghi `=DATE(y,m,d)` (chuỗi dd/mm/yyyy bị hiểu sai). **Tra cột theo tên tiêu đề, không theo chữ cái cột.**

**Tab giấy phép hiệu lực** – thứ tự cột: STT · Pháp nhân · Tên giấy phép · Hiệu lực đến · Còn lại (ngày) · Tình trạng · Việc cần làm | Hạng mục · Số–ngày cấp · Cơ quan cấp · Địa điểm · Bản scan | Hạn (ngày) (cột kỹ thuật cuối, "Còn lại" tính từ cột này).
Tô màu: Còn lại xanh > 365, vàng ≤ 365, đỏ ≤ 90 ngày; Tình trạng xanh (còn hiệu lực/hoàn tất), vàng (tạm giữ/đã nộp/đang làm thủ tục), đỏ (không gia hạn), xám (đã hủy).

**Tab hồ sơ & việc treo**: Pháp nhân · Thủ tục · Nhóm (A1–A8) · Ngày bắt đầu · Ngày nộp · Mã hồ sơ · Cơ quan · Hẹn trả · Trạng thái · Link thư mục · Ghi chú.

## Nhắc hạn (không quét hằng ngày)
1. **Calendar phapche**: mỗi giấy phép/nhiệm kỳ có hạn thật → 2 sự kiện, trước **6 tháng** và **3 tháng**. Hạn đổi → sửa sự kiện. Chỉ tạo khi được đồng ý.
2. **Rà soát đầu quý** (1/1, 1/4, 1/7, 1/10): liệt kê giấy phép/nhiệm kỳ có hạn trong quý → Todolist; quý không có hạn thì không báo.
3. Phạm vi: dòng có hạn thật (không tính "Không thời hạn"); nhiệm kỳ HĐQT & Chủ tịch HĐQT cũng ghi vào tab này.
4. Nghĩa vụ báo cáo gắn giấy phép → lịch P3 · 3.3, không theo dõi trùng.

## Quyền & giới hạn
Ghi Sheet/Calendar/Todolist: trình trước, xác nhận từng lần. Rà soát đầu quý: theo lệnh cho đến khi PC chốt đặt lịch tự động.

## Việc chờ chốt
- Chuyển bảng kiểm kê `../P3-quan-tri-dieu-hanh/dau-ra/3.2/` về `dau-ra/5.4/` của P5?
- Đặt lịch tự động rà soát đầu quý?
