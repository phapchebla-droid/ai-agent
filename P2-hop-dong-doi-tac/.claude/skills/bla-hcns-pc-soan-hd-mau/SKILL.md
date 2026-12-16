---
name: bla-hcns-pc-soan-hd-mau
description: >-
  Soạn hợp đồng MẪU cho học viên (tư vấn du học, đào tạo, KTX… theo chương trình/thông báo mới của BĐH)
  trên Google Docs bằng cách copy đúng form mẫu HĐ có sẵn trong Drive rồi sửa tại chỗ; thiết kế phụ lục phí
  và chính sách hoàn phí; rà soát vòng góp ý của PC/sếp; sau khi chốt thì gắn mã ô điền ${...} của ERP CTR
  để tải mẫu Word lên hệ thống in HĐ tự động. Dùng khi người dùng nói "soạn HĐ mẫu", "hợp đồng mẫu cho học viên",
  "HĐ cho chương trình mới", "gắn mã ô điền", "upload mẫu HĐ lên CTR", "mẫu Word CTR", "2.4".
---

# KỸ NĂNG: SOẠN HĐ MẪU HỌC VIÊN & GẮN MÃ Ô ĐIỀN CTR (SESSION P2 · 2.4)

SOP chi tiết, bài học, danh mục mã ô điền: `P2-hop-dong-doi-tac/mau/sop-2.4-soan-hd-mau-hoc-vien.md`. Quy tắc nhánh: `P2-hop-dong-doi-tac/CLAUDE.md`. Thẩm định chuyên sâu: skill `bla-hcns-pc-tham-dinh-hd`; kiến thức HĐ đào tạo/TVDH: `bla-hcns-pc-hop-dong`.

## 0. Quyền hạn
| Được tự làm (khi người dùng đã yêu cầu soạn/sửa) | Phải hỏi trước |
|---|---|
| Copy mẫu gốc trên Drive thành bản dự thảo mới, sửa nội dung bản dự thảo, đọc lại kiểm tra | Xóa (chỉ chuyển thùng rác) bản cũ; đổi tên/di chuyển file ngoài thư mục HĐ dịch vụ |
| Đọc HRM (thông báo BĐH), ERP CTR (mẫu biểu, chính sách) qua Claude in Chrome | Mọi thao tác ghi trên CTR: tải file mẫu, **Lưu mẫu**, sửa **chính sách** (giá gói, đợt trả) |
| Tra cứu web về điều kiện chương trình (ghi nguồn, "chưa xác minh" nếu chưa đối chiếu nguồn chính thức) | Sửa bản đã **PC chốt** – chỉ sửa đúng phần người dùng chỉ định |

- Sửa thẳng trên Google Docs, **không** dựng HTML/Word rồi tải lên (form xấu). Bản đã có Word gửi kèm → sửa bản copy Word (memory `word-file-sent-edit-word-copy`).
- Góp ý của sếp/PC mà người dùng nói "phân tích, chưa sửa" → chỉ phân tích, không ghi vào HĐ.
- PC đã chốt phần nào ("bảng này giữ nguyên", "để nguyên text của tôi") → không đụng nữa, kể cả khi thấy rủi ro: chỉ ghi vào nhật ký.

## 1. Quy trình
| Bước | Việc | Đầu ra |
|---|---|---|
| 1. Nhận việc | Loại HĐ, chương trình, căn cứ nội bộ (TB/QĐ BĐH trên HRM), mẫu gốc gần nhất (thư mục `00. HỢP ĐỒNG DỊCH VỤ BLA <năm>` – SOP mục 1), pháp nhân ký | Bảng thông tin đầu vào |
| 2. Nghiên cứu | Điều kiện chương trình (nguồn chính thức), định vị pháp lý (VD: TVDH ≠ đưa người đi lao động), ngành nghề/giấy phép của pháp nhân | Ghi chú căn cứ (ghi "chưa xác minh" khi cần) |
| 3. Dựng dự thảo | `copy_file` mẫu gốc → sửa tại chỗ qua Docs API (giữ nguyên form); tab: Hợp đồng · Phụ lục · Ghi chú PC (xóa trước khi dùng) | Link Google Docs |
| 4. Phí & hoàn phí | Đọc Doc "Tinh thần chung chính sách hoàn phí HĐ TVDH" (SOP mục 1) rồi soạn PL1 lộ trình + giá trị hạng mục + lộ trình thu; PL2 nguyên tắc + bảng trường hợp; PL3 xác nhận rủi ro – theo checklist SOP mục 3 | PL1–PL3 |
| 5. Vòng góp ý | Đọc lại phần PC tự sửa → đồng bộ các chỗ phụ thuộc (đánh số, dẫn chiếu, ghi chú); góp ý sếp → bảng phân tích (Vị trí · Hiện tại · Đề xuất · Lý do · Ai chốt) | Bảng đề xuất, bản cập nhật |
| 6. Chốt | Người dùng chốt bản → ghi `nhat-ky/YYYY-MM-DD.md` (bản chốt + điểm đã nêu nhưng không đưa vào) | Nhật ký |
| 7. Gắn mã CTR | Đọc danh sách "Ô điền dùng trong Word" ở `/ctr/document-templates/<id>/edit` + chính sách áp dụng → chèn `${...}` vào chỗ trống (SOP mục 4) → đọc lại kiểm tra → báo lệch giữa chính sách CTR và HĐ | Bảng mã đã gắn + hướng dẫn tải lên |

## 2. Quy tắc gắn mã ô điền (tóm tắt – chi tiết SOP mục 4)
- Chỉ thay **chỗ trống/thông tin biến đổi**: số HĐ, ngày lập, pháp nhân (Bên A), học viên, phụ huynh/giám hộ, bảng liên lạc, chữ ký, số tiền ưu đãi.
- **Bảng lịch thanh toán: mặc định giữ nguyên chữ của PC**; chỉ đổi sang dòng mẫu `${dot_stt} | ${dot_ten} | ${dot_so_tien} | ${dot_han}` khi người dùng yêu cầu rõ. Dòng ưu đãi → `${giam_gia}`.
- Không gắn mã cho câu tổng giá trị/bằng chữ nếu ý nghĩa mã không khớp (VD `${gia_tri_bang_chu}` là giá sau ưu đãi).
- Thấy chính sách CTR lệch HĐ (giá gói, số đợt, tên đợt) → **báo người dùng**, không tự sửa chính sách.
- Người dùng tự tải .docx từ Google Docs (Tệp → Tải xuống → .docx), kiểm tra đủ các tab/phụ lục, tải lên mẫu CTR, xem "Ô điền tìm thấy" và "Xem trước bằng dữ liệu mẫu".

## 3. Kỹ thuật (Docs API qua connector)
- `read_doc` của HĐ dài thường vượt giới hạn → kết quả tự lưu file JSON; đọc bằng PowerShell `ConvertFrom-Json`, duyệt cả ô bảng để lấy `startIndex` từng đoạn.
- Ghi bằng `update_doc` với `writeControl.requiredRevisionId`; sắp request theo **index giảm dần**; insert trước rồi delete sau để giữ định dạng; cách ly theo `tabId`.
- Script dựng request thay chuỗi theo regex trong từng đoạn: `scripts/gen-replace.ps1` (đầu vào: file JSON của `read_doc` + danh sách `{tab, p, re, n, repl, tail}`; hỗ trợ xóa dòng bảng).
- PowerShell 5.1 đọc sai chữ Việt trong file .ps1 không BOM → để chuỗi tiếng Việt trong file JSON (UTF-8), không viết thẳng trong .ps1.
- Sau mỗi lượt ghi: đọc lại, liệt kê chỗ đã đổi + chỗ còn "………" để chắc không sót.
- CTR mở bằng Claude in Chrome (phiên của người dùng). Chrome chưa kết nối → hướng dẫn người dùng đăng nhập lại tiện ích, không tự chuyển sang trình duyệt khác khi người dùng đã chọn Chrome.
