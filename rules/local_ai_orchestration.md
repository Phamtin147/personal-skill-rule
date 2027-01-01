---
trigger: model_decision
description: "Apply whenever interacting with, orchestrating, or offloading tasks to a local AI runtime (LM Studio, Ollama, llama.cpp, or localhost OpenAI-compatible LLM APIs) on any Windows or Linux machine: enforce runtime/model auto-discovery, strict quality gating vs. cloud frontier models, and mandatory VRAM cleanup."
---

# Rule: Engine- & Model-Agnostic Local AI Orchestration

Áp dụng cho mọi tác vụ có sử dụng hoặc tận dụng AI chạy cục bộ (Local LLM / Embeddings) trên **bất kỳ máy nào** (Windows, Linux/CachyOS, AMD hay NVIDIA).

## 1. Tuyệt đối không hardcode Engine hay tên Model
- Không bao giờ giả định máy đang chạy cố định `LM Studio`, `Ollama`, `llama-server` hay một model cố định nào.
- Luôn tự dò runtime đang hoạt động theo thứ tự: `LOCAL_AI_BASE_URL` -> `localhost:1234/v1/models` (LM Studio) -> `localhost:11434/v1/models` (Ollama) -> `localhost:8080/v1/models` (`llama-server`), hoặc dò CLI có sẵn (`lms`, `ollama`, `llama-server`) và lấy danh sách model thực tế đang có trên máy.
- Luôn giao tiếp qua chuẩn chung OpenAI-compatible API (`/v1/chat/completions`, `/v1/embeddings`) để script chạy đồng nhất trên mọi máy và mọi hệ điều hành.

## 2. Phân luồng Chất lượng Bắt buộc (Local vs. Cloud Frontier)
- **Ưu tiên offload sang AI Local (khi có sẵn trên máy):** tóm tắt log dài, trích xuất thực thể/thuật ngữ thô từ dữ liệu lớn, phân loại/gắn nhãn hàng loạt, xử lý dữ liệu riêng tư offline 100%, sinh embeddings cục bộ, hoặc dịch nháp tiếng Anh đơn giản khi offline.
- **Tuyệt đối giữ lại trên Cloud Frontier Model:**
  - Dịch thuật văn phong cao / Fansub chuẩn `/anime-sub-specialist` (đặc biệt nguồn **tiếng Ả Rập -> Việt**, giữ ma trận xưng hô 300–500 dòng và bảo toàn 1:1 thẻ ASS/FX) — tránh tình trạng model nhỏ trôi xưng hô, dịch sượng hoặc làm rách tag `{}`/`\N`.
  - Chuỗi tác vụ agentic nhiều bước phức tạp, gỡ lỗi kiến trúc sâu, hoặc đánh giá bảo mật quan trọng.

## 3. Vệ sinh VRAM & Tránh xung đột phần cứng
- Luôn đặt thời gian tự xả ngắn (`--ttl 180`–`300` với `lms`, `keep_alive: "3m"` với Ollama) và **chủ động xả sạch VRAM ngay sau khi chạy xong batch** (`lms unload --all` hoặc `ollama stop <model>`) để không chiếm GPU khi người dùng chơi game, render, hoặc chạy pin trên laptop.
- Nếu model local trả về sai định dạng/lỗi quá 2 lần hoặc không có runtime nào sẵn sàng, tự động quay về xử lý trực tiếp bằng cloud model mà không làm gián đoạn tác vụ.
