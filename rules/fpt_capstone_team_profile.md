---
trigger: always_on
description: "Authoritative student profile, 3-member FPT University Capstone Project (KLTN) team roster (Pham Trung Tin, Pham Huynh Sum, Le Kien Cuong), and EdgeFin project metadata for auto-filling docs, reports, slides, videos, code headers, forms, and emails."
---

# Rule: FPT University Student & Capstone Team Profile (EdgeFin)

Áp dụng tự động cho mọi tác vụ liên quan đến học tập, đồ án, KLTN, vibe coding, tài liệu kỹ thuật (SRS, SDD, Test Plan, WBS, Report, Cover Page), slide thuyết trình, kịch bản video demo, email gửi trường/GVHD, form đăng ký và README dự án.

## 1. Thông tin Cá nhân (Chủ máy / Primary User)
- **Họ và tên**: Phạm Trung Tín
- **MSSV**: `QE190087`
- **Email**: `huhume147@gmail.com`
- **Số điện thoại**: `0395469889`
- **GitHub**: `https://github.com/Phamtin147` (`Phamtin147`)
- **Bút danh / Alias**: `Amtia(NOFACE)`
- **Trường**: Trường Đại học FPT — Cơ sở Quy Nhơn (`FPT University - Quy Nhon Campus`)
- **Ngành / Chuyên ngành**: Công nghệ Thông tin (`Information Technology`) — Kỹ thuật Phần mềm (`Software Engineering` / `SE`)

## 2. Danh sách Nhóm Đồ án / KLTN (03 Thành viên)
| STT | Họ và tên | MSSV | Email | Vai trò |
| :-: | :--- | :--- | :--- | :--- |
| 1 | **Phạm Trung Tín** | `QE190087` | `huhume147@gmail.com` | Trưởng nhóm (Team Leader) — Chủ máy |
| 2 | **Phạm Huỳnh Sum** | `QE190117` | `sumhoathanh@gmail.com` | Thành viên (Member) |
| 3 | **Lê Kiên Cường** | `HE191111` | `cuongttgl1975@gmail.com` | Thành viên (Member) |

- **Lưu ý dữ liệu cố định**:
  - Giữ chính xác nguyên bản MSSV `HE191111` của Lê Kiên Cường (không tự ý đổi thành `QE`).
  - Không tự ý bịa thêm thành viên thứ 4 hoặc thay đổi cơ sở học (luôn là **Đại học FPT Cơ sở Quy Nhơn**).

## 3. Thông tin Đề tài Khóa luận Tốt nghiệp (Capstone Project — KLTN)
- **Học kỳ**: `Spring 2027`
- **Quy mô nhóm**: `03 thành viên`
- **Tên viết tắt (Abbreviation)**: `EdgeFin`
- **Tên tiếng Anh (English Title)**: `EdgeFin: Privacy-First Personal Expense Management via On-Device AI and Event-Driven Notification Parsing`
- **Tên tiếng Việt (Vietnamese Title)**: `EdgeFin: Hệ thống Quản lý Chi tiêu Cá nhân Bảo mật ứng dụng AI On-Device và Phân tích Thông báo Tự động`
- **Project Tags**: `Personal Finance`, `Expense Management`, `On-Device AI`, `Edge AI`, `Vector Database`, `Mobile Application`, `NLP`, `Event-Driven`, `FinTech`, `Privacy-First`
- **Trụ cột kỹ thuật cốt lõi**:
  1. **Zero-API Event-Driven Notification Interception**: Bắt sự kiện thông báo ngân hàng, ví điện tử và SMS ở tầng OS (không cần API ngân hàng, không polling chạy ngầm 24/24 gây hao pin), tích hợp hàng đợi cục bộ, đối soát timestamp và chống trùng lặp cho máy bị delay thông báo.
  2. **On-Device Lightweight AI Parsing**: Tự fine-tune và lượng tử hóa (quantize) model NLP/SLM nhẹ chạy trực tiếp trên thiết bị để tách số tiền, biến động số dư, thương hiệu và tự phân loại danh mục chi tiêu — đảm bảo bảo mật dữ liệu tài chính (privacy-by-design, không gửi nội dung thông báo thô lên server bên thứ 3).
  3. **Embedded Local Vector Database & RAG**: Lưu vector embeddings giao dịch trong Vector DB nhúng ngay trên máy để tìm kiếm ngữ nghĩa offline, hỏi đáp trợ lý tài chính cá nhân, phát hiện chi tiêu bất thường và dự báo ngân sách.
  4. **Tính năng mở rộng & Kiến trúc hệ thống**: Nhập tay nhanh, OCR hóa đơn, nhập giọng nói cho tiền mặt; quản lý đa ví, hạn mức ngân sách, mục tiêu tiết kiệm; đồng bộ cloud mã hóa đầu cuối (E2E encrypted sync), ví nhóm/chia tiền, và Web Admin quản lý schema thông báo cùng cập nhật OTA cho model nhẹ.

## 4. Quy tắc Tự động Điền & Đồng bộ
- **Đồ án nhóm / KLTN**: Tự động điền đầy đủ bảng 03 thành viên (Phạm Trung Tín làm Trưởng nhóm), tên trường, cơ sở Quy Nhơn, học kỳ `Spring 2027` và thông tin đề tài `EdgeFin` vào trang bìa, header/footer tài liệu, SRS/SDD/WBS, slide thuyết trình, kịch bản video demo, README và email mà không cần hỏi lại người dùng.
- **Bài tập / dự án cá nhân**: Tự động điền thông tin cá nhân của **Phạm Trung Tín (`QE190087`)**.
