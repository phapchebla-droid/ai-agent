# BLA LEGAL & COMPLIANCE HUB — HƯỚNG DẪN CHO CLAUDE

Tri thức nền (GEMINI.md, Knowledge Base, bản đồ tri thức) nằm trong `set-up-agent/` — chỉ tham chiếu, không sao chép ra đây. Từ 02/12/2026 không còn duy trì bản skill cho Antigravity: skill chỉ có một bản trong `.claude/skills/`.

## 1. Tài liệu nền (bắt buộc đọc)

@set-up-agent/GEMINI.md
@set-up-agent/docs/BLA_KNOWLEDGE_BASE.md

Tổng quan mô hình 4 luồng công việc: `set-up-agent/README.md`.

Bản đồ tri thức Pháp chế & HCNS (link Drive/ERP tới quy trình, văn bản, mẫu HĐ, giấy phép – tổng hợp 20/11/2026): `set-up-agent/docs/BLA_TRI_THUC_PHAP_CHE_HCNS.md` → đọc khi cần tìm tài liệu gốc.

## 2. Người dùng & cách trả lời

- Người dùng chính: chuyên viên Pháp chế BLA, không chuyên lập trình → hướng dẫn từng bước, dễ làm theo; chủ động làm phần việc được phép.
- Trả lời **tiếng Việt**, đi thẳng vào vấn đề; ưu tiên bảng biểu.
- Tư vấn/thẩm định pháp chế: dùng **khung 6 phần** trong GEMINI.md.
- Không bịa điều luật. Ghi rõ "chưa xác minh" khi chưa kiểm tra nguồn chính thức.

## 2a. Các nhánh dự án (mỗi nhánh có `CLAUDE.md` riêng + `mau/` SOP + `nhat-ky/` + `dau-ra/`)

| Nhánh | Thư mục | Session | Trạng thái |
|---|---|---|---|
| P1 · HCNS & HĐLĐ | `P1-hcns-hdld/` | 1.1 Nhân sự mới · 1.2 Tái ký · 1.3 QĐ nhân sự & báo cáo LĐ · 1.4 Báo cáo công việc · 1.5 HĐLĐ/HĐDV không theo mẫu | 1.1, 1.2 tự động; 1.3, 1.4, 1.5 theo lệnh |
| P2 · Pháp chế hợp đồng (agent tổng + 5 agent con trong `.claude/agents/`, tái cấu trúc 19/12/2026) | `P2-hop-dong-doi-tac/` | 2.1 Duyệt HĐ học viên CTR · 2.2 Rà soát/soạn HĐ · 2.3 Chấm dứt, thanh lý & tranh chấp · 2.4 Xây dựng HĐ loại 1 & mẫu Word CTR | Agent con: ① soạn thảo · ② thư viện HĐ · ③ phản biện độc lập · ④ tranh chấp · ⑤ căn cứ pháp lý (chỉ nạp khi mở phiên trong thư mục P2); 2.1 theo lệnh; 2.4 đã chạy lần đầu (HĐ Visa 17, 12/2026); 2.3 tranh chấp HĐ học viên đã chạy thật (12/2026), phần HĐ kinh tế còn khung; 2.2 SOP khung |
| P3 · Quản trị & điều hành | `P3-quan-tri-dieu-hanh/` | 3.1 Văn bản BĐH · ~~3.2~~ (chuyển sang P5, 22/12/2026) · 3.3 Báo cáo định kỳ & KTKS · 3.4 BLA Germany · 3.5 Báo cáo trung tâm ngoại ngữ | 3.1 đã chạy thử; 3.3, 3.4, 3.5 SOP khung, chờ chạy thử |
| P4 · Quy định pháp luật & tư vấn pháp lý | `P4-tu-van-phap-ly/` | 4.1 Tin pháp luật tuần → duyệt → HRM, bản tin tháng · 4.2 Tư vấn pháp lý theo yêu cầu · 4.3 Danh mục VBPL áp dụng (tủ luật) | 4.1 tự động tổng hợp (tin T6 8h · bản tin ngày 1), đăng HRM theo lệnh; 4.2, 4.3 SOP khung |
| P5 · Thủ tục hành chính & giấy phép (agent tổng + 6 agent con trong `.claude/agents/`, khởi tạo 22/12/2026, tách từ P3 · 3.2) | `P5-thu-tuc-hanh-chinh/` | 5.1 Phương án & điều kiện cấp phép · 5.2 Soạn & thẩm tra hồ sơ · 5.3 Nộp trực tuyến & theo dõi · 5.4 Sổ giấy phép & hiệu lực · 5.5 Thư viện quy định & biểu mẫu | Agent con: ① phương án · ② điều kiện · ③ soạn hồ sơ · ④ quy định & biểu mẫu · ⑤ nộp trực tuyến · ⑥ thẩm tra (góc cán bộ thụ lý); tất cả SOP khung, chờ trao đổi |

Khi làm việc thuộc nhánh nào → đọc `CLAUDE.md` và SOP của nhánh đó trước.

## 2b. Chuẩn cấu trúc thư mục & tên skill (sếp giao, chốt 02/12/2026)

- **Mỗi thư mục = một dự án**: `P<số>-<ten-du-an>/` gồm `CLAUDE.md` (vai trò chuyên gia, agent làm gì, chức năng, nhiệm vụ, cấu trúc thư mục) + `.claude/skills/` + `mau/` + `nhat-ky/` + `dau-ra/`.
- **Skill đặt trong `.claude/skills/`**: skill riêng → trong dự án; skill dùng chung → `.claude/skills/` ở gốc. Mỗi skill chỉ có **một bản** (không còn bản Antigravity – chốt 02/12/2026).
- **Tên skill `bla-[phòng ban]-[việc]`**: Pháp chế `bla-hcns-pc-` · HCNS `bla-hcns-` · Marketing `bla-mkt-` · Hợp tác quốc tế `bla-sas-` · Đào tạo `bla-aca-` · Tuyển sinh `bla-sale-`. `name:` trong SKILL.md trùng tên thư mục.
- **Tạo dự án/skill mới** → dùng skill `bla-hcns-pc-khoi-tao-du-an` (có mẫu `CLAUDE.md`). Gõ `/init` trong thư mục dự án cũng được, sau đó Claude chỉnh lại theo mẫu.

## 3. Skill theo luồng công việc

| Luồng | Skill | Vị trí |  Dùng khi |
|---|---|---|---|
| Khởi tạo dự án | `bla-hcns-pc-khoi-tao-du-an` | `.claude/skills/` (chung) | Tạo dự án/agent mới, tạo skill mới đúng chuẩn |
| Thẩm định hợp đồng | `bla-hcns-pc-tham-dinh-hd` | `.claude/skills/` (chung) | Rà soát 5 bước, lập Legal Review Memo |
| HCNS & lao động | `bla-hcns-pc-lao-dong` | `P1-hcns-hdld/.claude/skills/` | HĐLĐ, phụ lục lương, NDA, cam kết đào tạo, QĐ nhân sự (kiến thức chung); soạn HĐLĐ/HĐDV không theo mẫu (P1 · 1.5) |
| Nhân sự mới (P1 · 1.1) | `bla-hcns-pc-nhan-su-moi` | `P1-hcns-hdld/.claude/skills/` | Form → HRM → HĐTV/HĐDV + CKBM → Drive → HĐ điện tử → Todolist (lịch 9h) |
| Tái ký HĐ (P1 · 1.2) | `bla-hcns-pc-tai-ky-hdld` | `P1-hcns-hdld/.claude/skills/` | Lọc HĐ sắp hết hạn → review → HĐ mới / chấm dứt |
| Duyệt HĐ học viên CTR (P2 · 2.1) | `bla-hcns-pc-duyet-hd-ctr` | `P2-hop-dong-doi-tac/.claude/skills/` | Quét hàng đợi "Chờ pháp chế rà" trên CTR |
| Soạn HĐ mẫu học viên (P2 · 2.4) | `bla-hcns-pc-soan-hd-mau` | `P2-hop-dong-doi-tac/.claude/skills/` | Soạn HĐ mẫu cho chương trình/gói mới trên Google Docs, phí & hoàn phí, gắn mã ô điền `${...}` để tải mẫu Word lên CTR |
| Tranh chấp HĐ học viên (P2 · 2.3) | `bla-hcns-pc-tranh-chap-hoc-vien` | `P2-hop-dong-doi-tac/.claude/skills/` | Gia đình HV không đồng ý phương án thôi học/thanh lý → TB phản hồi đơn (3 phần), TB vi phạm & bảo lưu quyền, ghi vào Doc mẫu theo tab |
| Hợp đồng & đối tác | `bla-hcns-pc-hop-dong` | `P2-hop-dong-doi-tac/.claude/skills/` | Soạn/rà soát HĐ đào tạo, du học, thuê nhà, hợp tác, thanh lý |
| Văn bản điều hành BĐH (P3 · 3.1) | `bla-hcns-pc-van-ban-bdh` | `P3-quan-tri-dieu-hanh/.claude/skills/` | Soạn TB/QĐ/CV-BĐH → sổ 00C → tải scan lên HRM, đăng thông báo |
| Báo cáo lao động định kỳ (P3 · 3.3 · nhóm LĐ-xx) | `bla-hcns-pc-bao-cao-lao-dong` | `P3-quan-tri-dieu-hanh/.claude/skills/` | Lập danh sách từ BHXH + HRM → file mẫu 145 → nhập cổng hces.vn → người dùng ký/nộp |
| Quản trị & điều hành | `bla-hcns-pc-quan-tri-dn` | `P3-quan-tri-dieu-hanh/.claude/skills/` | QĐ ban hành quy trình, HĐQT/ĐHĐCĐ, tăng vốn (văn bản nội bộ làm thành phần hồ sơ ĐKKD) |
| Thủ tục hành chính & giấy phép (P5) | `bla-hcns-pc-thu-tuc-hanh-chinh` | `P5-thu-tuc-hanh-chinh/.claude/skills/` | ĐKKD, xin/điều chỉnh/gia hạn giấy phép, đánh giá điều kiện, soạn & thẩm tra hồ sơ, nộp trực tuyến, theo dõi hiệu lực giấy phép, thư viện biểu mẫu |
| BLA Germany & quốc tế | `bla-hcns-pc-germany` | `P3-quan-tri-dieu-hanh/.claude/skills/` | GmbH, chuyển nhượng vốn, mô hình BLA–AVT, TELC |
| Tra cứu toàn hệ thống (chỉ đọc, mọi nhánh) | `bla-hcns-pc-tra-cuu-toan-he-thong` | `.claude/skills/` (chung) | Cần nhìn bao quát, đối chiếu chéo P1–P5, đánh giá tác động văn bản mới tới mọi mẫu/quy trình |
| Tin pháp luật tuần (P4 · 4.1) | `bla-hcns-pc-tin-phap-luat-tuan` | `P4-tu-van-phap-ly/.claude/skills/` | PC duyệt tin → ảnh tổng hợp → đăng HRM (nháp rồi xuất bản) → gửi Zalo nhóm BLĐ và kế toán |
| Quy định pháp luật & tư vấn (P4) | `bla-hcns-pc-tu-van-phap-ly` | `P4-tu-van-phap-ly/.claude/skills/` | Cập nhật luật mới, đánh giá tác động, tư vấn pháp lý khung 6 phần, tra hiệu lực/tủ luật |

> Sửa skill: sửa thẳng `SKILL.md` tại vị trí ở bảng trên (hoặc nhờ Claude sửa), mở phiên mới để nạp lại. Skill của dự án chỉ tự hiện khi mở phiên trong thư mục dự án đó (hoặc khi làm việc với file trong đó).

## 4. Tài khoản Google

- Claude kết nối Google Workspace (Drive, Docs, Sheets, Calendar, Gmail) bằng tài khoản **phapche.bla@gmail.com**. Theo người dùng xác nhận (19/11/2026), tài khoản này có quyền truy cập toàn bộ thư mục Drive nêu trong GEMINI.md/Knowledge Base.

## 5. Nguồn dữ liệu nhân sự

| Nguồn | Vị trí | Ghi chú |
|---|---|---|
| **HRM (nguồn chuẩn)** | https://tiengduc.bla.vn/hrm/dashboard | Truy cập qua Claude in Chrome bằng phiên đăng nhập của người dùng. Danh sách: `/hrm/employees?status=active` (phân trang `&page=N`). Dashboard có lịch sinh nhật theo tháng. |
| Sheet "Rà soát HĐ nhân sự" | Drive ID `1mnj0ZeKNep2rrk8PLPn6cbwkxC4-TwhOhoaBuWwLf6g`, tab `DS nhân sự` | Ngày sinh ở cột AF/AG/AH (ngày/tháng/năm). Đã phát hiện thiếu/lệch so với HRM (19/11/2026) → chỉ dùng để đối chiếu. |
| Sheet "THÔNG TIN NHÂN SỰ MỚI" | Drive ID `1cVomGHqKmhWB9Qwp5W9xShXEGwdj5kwfEYFazcH9vAo` | Dữ liệu Google Form onboarding. |

## 6. Quy tắc thao tác (bắt buộc)

1. **Xác nhận trước khi ghi**: sửa/tạo dữ liệu trên HRM, Drive, Docs, Sheets, gửi email, lịch → điền sẵn, trình người dùng xem, chỉ lưu khi được đồng ý rõ ràng. Mỗi lần lưu xác nhận riêng.
2. **Không tự nhập**: số CCCD/hộ chiếu, MST cá nhân, số sổ BHXH, số tài khoản ngân hàng, mật khẩu → người dùng/HCNS tự nhập.
3. **Không xóa** nhân sự/hồ sơ; ưu tiên chuyển trạng thái (VD: "Nghỉ việc"). Xóa chỉ khi người dùng yêu cầu và xác nhận.
4. Dữ liệu nhân sự, lương là **mật**: không đưa ra dịch vụ bên ngoài, không ghi vào URL.
5. Khi HRM và Sheet mâu thuẫn: báo rõ từng điểm lệch, không tự sửa bên nào.
6. **Ghi Todolist ngắn gọn** (người dùng chốt 08/12/2026, áp dụng mọi luồng): mỗi dòng tối đa 2 dòng chữ – dòng 1: `[luồng] việc – tên – phòng – mã NV/số – mốc ngày – link`; dòng 2 (nếu có): `Cần HCNS/PC: …` chỉ liệt kê việc người dùng phải làm, vài chữ mỗi việc. Không kể lại các bước đã làm, không ghi số HĐ điện tử/mã lương/lỗi HRM đã biết – chi tiết để ở `nhat-ky/`.

## 7. Sao lưu GitHub (tự động – người dùng chốt 20/11/2026)

Workspace là kho git, nhánh `main`, đẩy lên repo **Private** https://github.com/phapchebla-droid/ai-agent (Git: `C:\Program Files\Git\cmd\git.exe`).

- **Tự đẩy, không cần người dùng nhắc**: mỗi khi Claude sửa hoặc tạo file cấu hình/quy trình (các `CLAUDE.md`, skill, SOP trong `mau/`, `GEMINI.md`, `.gitignore`…), cuối lượt làm việc thì commit (ghi chú tiếng Việt, nói rõ thay đổi gì) và `git push`, rồi báo người dùng một dòng.
- **Trước mỗi lần đẩy**: chạy `git status --ignored`, đọc phần thay đổi (`git diff --cached`). Không đẩy tên/SĐT/email/mã NV/lương của nhân sự, số CCCD/MST/BHXH/STK, tỷ lệ vốn, mức phí, giá phát hành. File mới có dữ liệu như vậy → thêm vào `.gitignore`, không commit, báo người dùng.
- **Không bao giờ đẩy**: những gì `.gitignore` loại trừ (`nhat-ky/`, `dau-ra/`, `mau-goc/`, file Word/Excel/PDF/ảnh, `BLA_KNOWLEDGE_BASE.md`, `set-up-agent/README.md`, skill `bla-hcns-pc-germany`, `bla-hcns-pc-quan-tri-dn`). Không dùng `git add -f`, không `push --force`, không xóa lịch sử.
- Lượt chạy tự động 1.1 (9h hằng ngày) chỉ ghi `nhat-ky/` → không cần đẩy.
- Đẩy lỗi vì cần đăng nhập → chạy lại lệnh push trong tab Terminal để hiện cửa sổ đăng nhập, nhờ người dùng đăng nhập.
