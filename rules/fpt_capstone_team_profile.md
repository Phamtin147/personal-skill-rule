---
trigger: model_decision
description: "Apply whenever working on FPT University coursework, Capstone/KLTN (SEP490), EdgeFin, SRS/SDD/Test Plan/WBS/reports, slides, demo scripts, code headers, forms, or emails needing student profile (Pham Trung Tin, QE190087), 3-member team roster, 2 supervisors, or EdgeFin metadata."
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

## 2. Danh sách Giảng viên Hướng dẫn (02 Supervisors) & Nhóm Đồ án (03 Thành viên)

### Giảng viên Hướng dẫn (Supervisors — SEP490)
| STT | Họ và tên | Số điện thoại | Email | Học vị |
| :-: | :--- | :--- | :--- | :-: |
| Supervisor 1 | **Lê Văn Khang** | `0342611386` | `khanglv4@fpt.edu.vn` | `Mr.Khang` |
| Supervisor 2 | **Nguyễn Đăng Khoa** | `0984290981` | `khoand96@fe.edu.vn` | `Mr.Khoa` |

### Thành viên Nhóm KLTN (03 Thành viên — Chuyên ngành SE)
| STT | Họ và tên | MSSV | Số điện thoại | Email | Vai trò |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | **Phạm Trung Tín** | `QE190087` | `0395469889` | `huhume147@gmail.com` | Trưởng nhóm (Team Leader) — Chủ máy |
| 2 | **Phạm Huỳnh Sum** | `QE190117` | `0337246416` | `sumhoathanh@gmail.com` | Thành viên (Member) |
| 3 | **Lê Kiên Cường** | `HE191111` | `0899291352` | `cuongttgl1975@gmail.com` | Thành viên (Member) |

- **Lưu ý dữ liệu cố định**:
  - Giữ chính xác nguyên bản MSSV `HE191111` của Lê Kiên Cường (không tự ý đổi thành `QE`).
  - Không tự ý bịa thêm thành viên thứ 4 hoặc thay đổi cơ sở học (luôn là **Đại học FPT Cơ sở Quy Nhơn**).

## 3. Thông tin Đề tài Khóa luận Tốt nghiệp (Capstone Project — KLTN)
- **Repository chính (Tag: `đồ án`)**: `https://github.com/Phamtin147/EdgeFin` (Branch: `main`, Local: `D:\Dev\EdgeFin` kèm junction `~/.gemini/antigravity/scratch/EdgeFin` trên Windows / `~/EdgeFin` trên Linux)
- **Học kỳ**: `Spring 2027` (mã môn `SEP490`, chuyên ngành `SE / <IS>`)
- **Quy mô nhóm**: `03 thành viên` (Chuyên ngành SE — xác nhận Phương án 1 với FUQN: giữ 03 thành viên và triển khai 04 hạng mục AI cốt lõi on-device)
- **Tên viết tắt (Abbreviation)**: `EdgeFin`
- **Tên tiếng Anh (English Title)**: `EdgeFin: Privacy-First Personal Expense Management via On-Device AI and Event-Driven Notification Parsing`
- **Tên tiếng Việt (Vietnamese Title)**: `EdgeFin: Hệ thống quản lý chi tiêu cá nhân ưu tiên quyền riêng tư, ứng dụng AI trên thiết bị để phân tích thông báo theo sự kiện`
- **Project Tags**: `Personal Finance`, `Expense Management`, `On-Device AI`, `Edge AI`, `Vector Database`, `Mobile Application`, `NLP`, `Event-Driven`, `FinTech`, `Privacy-First`
- **Phạm vi sản phẩm chốt**: **100% Quản lý chi tiêu cá nhân đa tài khoản trên Android** (nhiều ngân hàng, ví điện tử, tiền mặt; tự nhận diện chuyển khoản nội bộ giữa các tài khoản của chính mình; **không** làm ví nhóm/quỹ chung nhiều người dùng để giữ tuyệt đối trọng tâm *Personal* và *Privacy-First*).
- **Trụ cột kỹ thuật & 04 Mô-đun AI cốt lõi**:
  1. **Zero-API Event-Driven Notification Interception**: Bắt sự kiện thông báo ngân hàng, ví điện tử và SMS ở tầng OS qua Native Android `NotificationListenerService` (Kotlin) không polling 24/24, tích hợp hàng đợi cục bộ `WorkManager`, đối soát timestamp và chống trùng lặp SHA-256 (120s) cho máy bị delay thông báo.
  2. **AI Module 1 — Two-Stage On-Device Vietnamese Financial IE & Categorization**: Bộ dữ liệu ẩn danh `EdgeFin-VN-FinNotif` (10.000+ mẫu từ 12+ ngân hàng/ví điện tử VN + tập unseen-bank holdout); Tầng 1 Gatekeeper Classifier (`INT8 ONNX`, `< 15 ms`) lọc OTP/quảng cáo; Tầng 2 fine-tuned SLM (`LoRA/QLoRA`, `Qwen2.5-0.5B` / `Qwen3-0.6B`, `GGUF Q4_K_M` + GBNF JSON) kèm tầng dự phòng Distilled Encoder (`PhoBERT`/`XLM-R` `INT8`) cho máy RAM thấp (`< 6 GB`), trích xuất JSON chuẩn hóa + Active Learning cục bộ qua bộ nhớ vector.
  3. **AI Module 2 — Embedded Local Vector Database & Hybrid Offline Financial RAG**: Kiến trúc tách lớp Zero-PII — `SQLCipher` (`AES-256` + Android Keystore) lưu 100% dữ liệu giao dịch nhạy cảm; `ObjectBox` HNSW chỉ lưu `{tx_uuid, embedding[384]}` (từ `multilingual-e5-small INT8 ONNX`, 0 bytes PII). Kết hợp truy vấn SQL xác định (tránh ảo giác số học) + tìm kiếm ngữ nghĩa Vector + tổng hợp trả lời tiếng Việt hoàn toàn offline (chạy được cả ở Airplane Mode).
  4. **AI Module 3 — Real-Time Spending Anomaly Detection & Cash-Flow Forecasting**: Phát hiện bất thường cục bộ (Isolation Forest ONNX + rolling 60-day Modified Z-Score + phát hiện trừ tiền trùng 10 phút) và dự báo dòng tiền / tốc độ tiêu ngân sách cuối tháng (Holt-Winters + LightGBM ONNX).
  5. **AI Module 4 & Hạ tầng hỗ trợ (FastAPI + PostgreSQL 17 + React/TS)**: Quét hóa đơn bán lẻ (On-Device Receipt OCR bằng `Google ML Kit` / `PaddleOCR-lite`) và nhập liệu bằng giọng nói tiếng Việt offline (`sherpa_onnx` `zipformer-vi`) cho tiền mặt; dùng offline mặc định không cần đăng nhập; tùy chọn đồng bộ đa thiết bị mã hóa đầu cuối Zero-Knowledge qua tài khoản (`Email + Password` + tùy chọn `PIN 6 số` dùng `Argon2id` dual-branch key derivation + `AES-256-GCM`, server chỉ lưu ciphertext); và Web Admin MLOps Portal quản lý cập nhật OTA model AI (`SHA-256`, theo Tier A/B) cùng danh mục whitelist/schema ngân hàng fallback.
- **Phân công phụ trách chuẩn (03 thành viên)**:
  - **Phạm Trung Tín (`QE190087` — 34%)**: AI/ML Pipeline (Dataset `EdgeFin-VN-FinNotif`, Fine-tuning/Quantization, Vector DB & Offline Hybrid RAG, Anomaly & Forecasting) và Kiến trúc hệ thống.
  - **Phạm Huỳnh Sum (`QE190117` — 33%)**: Flutter Mobile App UI/UX (*Celestial Vault*), Native Android Kotlin (`NotificationListenerService`, `WorkManager`, dedup), Receipt OCR & Voice Input (`sherpa_onnx`), `SQLCipher`.
  - **Lê Kiên Cường (`HE191111` — 33%)**: Backend `FastAPI + PostgreSQL 17` (Auth, Zero-Knowledge Account E2E Sync, Dynamic Bank Whitelist/Schema Registry), Web Admin MLOps Portal (OTA Model Registry & Benchmark Dashboard), CI/CD & kiểm thử bảo mật MitM/QA.

## 4. Quy tắc Tự động Điền & Đồng bộ
- **Đồ án nhóm / KLTN**: Tự động điền đầy đủ bảng 02 GVHD (Lê Văn Khang, Nguyễn Đăng Khoa), bảng 03 thành viên (Phạm Trung Tín làm Trưởng nhóm), tên trường, cơ sở Quy Nhơn, học kỳ `Spring 2027` và thông tin đề tài `EdgeFin` vào trang bìa, header/footer tài liệu, SRS/SDD/WBS, slide thuyết trình, kịch bản video demo, README và email mà không cần hỏi lại người dùng.
- **Bài tập / dự án cá nhân**: Tự động điền thông tin cá nhân của **Phạm Trung Tín (`QE190087`)**.





## Official FPT SP27 KLTN Timeline (`SE_AI`) — Mandatory Deadline Reminders
- **08/01/2027 — Đề cương chi tiết** *(HĐ review nguội)*: Bài toán, mục tiêu, phạm vi, giải pháp dự kiến, sản phẩm đầu ra, tiêu chí nghiệm thu, kế hoạch thực hiện & phân công thành viên.
- **22/01/2027 — Nộp sản phẩm Review 1** *(HĐ trực tiếp)*: Report 1 (Project Introduction), Report 2 (PMP Baseline), Report 3 (SRS), Report 4 (SDD thiết kế tổng thể).
- **19/02/2027 — Nộp sản phẩm Review 2** *(HĐ trực tiếp)*: Report 1–3 cập nhật, Report 4 (SDD chi tiết), Report 5 (STD + test cases + kết quả ban đầu), Source Code, sản phẩm hoàn thành/tích hợp/kiểm thử chức năng cốt lõi, báo cáo tiến độ thực tế vs PMP.
- **19/03/2027 — Nộp sản phẩm Hội đồng 1.1** *(HĐ trực tiếp)*: Sản phẩm hoàn thiện, Source Code & Software Package, Báo cáo KLTN đầy đủ (Report 1–7), kết quả kiểm thử hệ thống, Slide bảo vệ.
- **09/04/2027 — Nộp sản phẩm Hội đồng 1.2** *(HĐ trực tiếp)*: Sản phẩm & báo cáo hoàn chỉnh sau chỉnh sửa theo nhận xét HĐ 1.1, báo cáo giải trình chỉnh sửa, hồ sơ nộp & slide bảo vệ chính thức.
