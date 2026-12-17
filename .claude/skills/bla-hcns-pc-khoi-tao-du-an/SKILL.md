---
name: bla-hcns-pc-khoi-tao-du-an
description: Khởi tạo một dự án (thư mục agent) mới theo chuẩn BLA – tạo cây thư mục P<số>-<ten-du-an>/ gồm CLAUDE.md, .claude/skills/, mau/, nhat-ky/, dau-ra/; viết CLAUDE.md theo mẫu (agent làm gì, chức năng, nhiệm vụ/session, nguồn dữ liệu, cấu trúc thư mục, quy tắc); tạo skill mới đúng chỗ và đúng quy ước tên bla-[phòng ban]-[việc]. Dùng khi người dùng nói "tạo dự án mới", "khởi tạo agent", "/init", "thêm nhánh P4", "tạo skill mới", "đặt tên skill", hoặc hỏi về cấu trúc thư mục chuẩn.
---

# Khởi tạo dự án & skill theo chuẩn BLA

Áp dụng cho mọi dự án trong workspace `H:\ai-agent`. Người dùng không chuyên lập trình → làm hộ, hỏi ít, trình kết quả bằng bảng.

## 1. Quy ước bắt buộc

### 1.1 Mỗi thư mục = một dự án (một agent)
```
H:\ai-agent\
├── CLAUDE.md                     ← quy tắc chung toàn workspace
├── .claude/skills/               ← CHỈ skill dùng chung nhiều dự án
├── set-up-agent/                 ← tri thức nền (GEMINI.md, docs/)
└── P<số>-<ten-du-an>/            ← mỗi dự án một thư mục
    ├── CLAUDE.md                 ← agent này làm gì (theo mẫu mục 3)
    ├── .claude/skills/           ← skill riêng của dự án
    │   └── bla-<pb>-<viec>/SKILL.md
    ├── mau/                      ← SOP (sop-<số>.<số>-<ten>.md), bảng ánh xạ; mau-goc/ = file mẫu gốc (không đẩy git)
    ├── nhat-ky/                  ← nhật ký YYYY-MM-DD.md (mật, không đẩy git)
    └── dau-ra/                   ← bản nháp xuất ra (không đẩy git)
```
- Tên thư mục: `P<số thứ tự>-<ten-khong-dau-gach-noi>` (VD `P4-tuyen-dung`).
- Session trong dự án đánh số `<số dự án>.<số>` (VD 4.1, 4.2), mỗi session một SOP trong `mau/`.

### 1.2 Tên skill: `bla-[phòng ban]-[việc]`
| Phòng ban | Tiền tố | Ví dụ |
|---|---|---|
| Pháp chế (thuộc HCNS) | `bla-hcns-pc-` | `bla-hcns-pc-nhan-su-moi` |
| Hành chính nhân sự | `bla-hcns-` | `bla-hcns-tao-jd` |
| Marketing | `bla-mkt-` | `bla-mkt-lich-dang-bai` |
| Hợp tác quốc tế | `bla-sas-` | `bla-sas-ho-so-visa` |
| Đào tạo | `bla-aca-` | `bla-aca-xep-lop` |
| Tuyển sinh | `bla-sale-` | `bla-sale-bao-gia` |

- Phần `[việc]`: tiếng Việt không dấu, chữ thường, nối bằng `-`, ngắn (2–4 từ).
- Trường `name:` trong SKILL.md phải **trùng đúng** tên thư mục skill.
- Phòng ban chưa có trong bảng → hỏi người dùng mã viết tắt, rồi bổ sung bảng này.

### 1.3 Skill đặt ở đâu
- Chỉ dự án đó dùng → `P<số>-…/.claude/skills/<ten-skill>/SKILL.md`.
- Nhiều dự án dùng → `H:\ai-agent\.claude\skills\<ten-skill>\SKILL.md`.
- Skill có dữ liệu mật (tên người, tỷ lệ vốn, mức phí, giá) → thêm đường dẫn skill vào `.gitignore` **trước** khi tạo file.

## 2. Các bước khởi tạo dự án mới

1. Hỏi gọn (một lần, dạng bảng) những gì chưa rõ: tên dự án, phòng ban, mục tiêu, **vai trò chuyên gia** (chức danh, số năm kinh nghiệm, lĩnh vực của BLA, thị trường), danh sách session, nguồn dữ liệu (HRM/Drive/Sheet), có chạy tự động không.
   - Vai trò phải cụ thể, đúng lĩnh vực (VD "giám đốc marketing 30 năm kinh nghiệm thị trường du học Đức – XKLĐ, Việt Nam/Đông Nam Á"), không ghi chung chung "trợ lý". Thiếu vai trò, agent không dùng đúng kiến thức chuyên môn → kết quả lệch.
   - Sau khi có kế hoạch khung: yêu cầu agent hỏi lại người dùng mọi thông tin còn thiếu, rồi cùng người dùng "tâm sự" – ghi kinh nghiệm thực tế (cách làm lâu nay, cái gì hiệu quả, lỗi hay gặp) vào SOP `mau/`.
2. Xác định số `P<n>` tiếp theo (xem các thư mục `P*` đang có).
3. Tạo thư mục: `CLAUDE.md`, `.claude/skills/`, `mau/`, `nhat-ky/`, `dau-ra/`.
4. Viết `CLAUDE.md` theo mẫu `mau-claude-md.md` (cùng thư mục với skill này), điền đủ các mục, chỗ chưa biết ghi "chờ trao đổi".
5. Nếu cần skill: tạo theo mục 1.2–1.3, có frontmatter `name` + `description` (mô tả rõ "dùng khi…" để Claude tự nhận).
6. Mỗi session tạo SOP khung `mau/sop-<n>.<m>-<ten>.md` (mục tiêu, đầu vào, các bước, đầu ra, quyền tự động, giới hạn).
7. Cập nhật bảng "Các nhánh dự án" và bảng skill trong `H:\ai-agent\CLAUDE.md`.
8. **Chỉ dựng khung**: không chạy thử luồng khi chưa trao đổi với người dùng.
9. Commit + push theo mục 7 của `CLAUDE.md` gốc, báo người dùng một dòng.

## 3. Lệnh `/init` có sẵn
`/init` của Claude Code cũng tạo được `CLAUDE.md`, nhưng không theo khuôn BLA. Khi người dùng gõ `/init` trong một thư mục dự án → sau khi `/init` chạy xong, sắp xếp lại nội dung theo mẫu `mau-claude-md.md` và kiểm tra đủ cấu trúc ở mục 1.1.
