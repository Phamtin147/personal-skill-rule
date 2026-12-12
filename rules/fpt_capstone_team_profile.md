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
- **Repository chính (Tag: `đồ án`)**: `https://github.com/Phamtin147/EdgeFin` (Branch: `main`, Local: `~/.gemini/antigravity/scratch/EdgeFin` trên Windows / `~/EdgeFin` trên Linux)
- **Học kỳ**: `Spring 2027`
- **Quy mô nhóm**: `03 thành viên` (Chuyên ngành SE — xác nhận Phương án 1 với FUQN: giữ 03 thành viên và triển khai 04 hạng mục AI cốt lõi on-device)
- **Tên viết tắt (Abbreviation)**: `EdgeFin`
- **Tên tiếng Anh (English Title)**: `EdgeFin: Privacy-First Personal Expense Management via On-Device AI and Event-Driven Notification Parsing`
- **Tên tiếng Việt (Vietnamese Title)**: `EdgeFin: Hệ thống Quản lý Chi tiêu Cá nhân Bảo mật ứng dụng AI On-Device và Phân tích Thông báo Tự động`
- **Project Tags**: `Personal Finance`, `Expense Management`, `On-Device AI`, `Edge AI`, `Vector Database`, `Mobile Application`, `NLP`, `Event-Driven`, `FinTech`, `Privacy-First`
- **Trụ cột kỹ thuật & 04 Mô-đun AI cốt lõi**:
  1. **Zero-API Event-Driven Notification Interception**: Bắt sự kiện thông báo ngân hàng, ví điện tử và SMS ở tầng OS qua Native Android `NotificationListenerService` (Kotlin) không polling 24/24, tích hợp hàng đợi cục bộ `WorkManager`, đối soát timestamp và chống trùng lặp SHA-256 cho máy bị delay thông báo.
  2. **AI Module 1 — Two-Stage On-Device Vietnamese Financial IE & Categorization**: Bộ dữ liệu ẩn danh `EdgeFin-VN-FinNotif` (10.000+ mẫu từ 12+ ngân hàng/ví điện tử VN + tập unseen-bank holdout); Tầng 1 Gatekeeper Classifier (`INT8 ONNX`, `< 15 ms`) lọc OTP/quảng cáo; Tầng 2 fine-tuned SLM (`LoRA/QLoRA`, `GGUF Q4_K_M`) kèm tầng dự phòng Distilled Encoder (`INT8`) cho máy RAM thấp, trích xuất JSON chuẩn hóa + Active Learning cục bộ qua bộ nhớ vector.
  3. **AI Module 2 — Embedded Local Vector Database & Hybrid Offline Financial RAG**: Embedding đa ngữ lượng tử hóa lưu trong `SQLite-vec` / `ObjectBox` HNSW nằm trong `SQLCipher` (`AES-256`), kết hợp truy vấn SQL xác định (tránh ảo giác số học) + tìm kiếm ngữ nghĩa Vector + tổng hợp trả lời tiếng Việt hoàn toàn offline (chạy được cả ở Airplane Mode).
  4. **AI Module 3 — Real-Time Spending Anomaly Detection & Cash-Flow Forecasting**: Phát hiện bất thường cục bộ (Isolation Forest + Modified Z-Score theo danh mục/thương hiệu) và dự báo dòng tiền / tốc độ tiêu ngân sách cuối tháng (LightGBM / Seasonal Exponential Smoothing ONNX).
  5. **AI Module 4 & Hệ sinh thái mở rộng**: Quét hóa đơn bán lẻ (On-Device Receipt OCR + structured extraction) và nhập liệu bằng giọng nói tiếng Việt cho tiền mặt; quản lý đa ví, ngân sách, mục tiêu tiết kiệm; đồng bộ cloud mã hóa đầu cuối zero-knowledge (`AES-256-GCM`), ví nhóm/chia tiền, và Web Admin Portal đóng vai trò Model Registry quản lý cập nhật OTA (`SHA-256`) theo cấu hình thiết bị.
- **Phân công phụ trách chuẩn (03 thành viên)**:
  - **Phạm Trung Tín (`QE190087`)**: AI/ML Pipeline (Dataset, Fine-tuning/Quantization, Vector DB & Offline Hybrid RAG, Anomaly & Forecasting) và Kiến trúc hệ thống.
  - **Phạm Huỳnh Sum (`QE190117`)**: Flutter Mobile App UI/UX, Native Android Event-Driven Listener & Queue, Receipt OCR & Voice Input, `SQLCipher`.
  - **Lê Kiên Cường (`HE191111`)**: Backend E2E Encrypted Sync, Ví nhóm/chia tiền, Web Admin Model Registry (MLOps OTA), CI/CD & kiểm thử bảo mật/QA.

## 4. Quy tắc Tự động Điền & Đồng bộ
- **Đồ án nhóm / KLTN**: Tự động điền đầy đủ bảng 03 thành viên (Phạm Trung Tín làm Trưởng nhóm), tên trường, cơ sở Quy Nhơn, học kỳ `Spring 2027` và thông tin đề tài `EdgeFin` vào trang bìa, header/footer tài liệu, SRS/SDD/WBS, slide thuyết trình, kịch bản video demo, README và email mà không cần hỏi lại người dùng.
- **Bài tập / dự án cá nhân**: Tự động điền thông tin cá nhân của **Phạm Trung Tín (`QE190087`)**.
