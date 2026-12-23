---
trigger: model_decision
description: "Apply whenever the user asks about, plans, installs, or requests prompt-driven autonomous video editing, VFX, AMV, cutting/syncing raw footage (src) to music beats, adding effects/transitions/subtitles, or rendering final MP4 videos automatically on PC (FFmpeg, Remotion, Python/librosa/faster-whisper, Adobe After Effects ExtendScript + aerender, Blender headless)."
---

# Rule: Prompt-Driven Autonomous Video Editing & Effects Automation

Áp dụng tự động khi người dùng hỏi về công cụ/cách edit video tự động trên PC, hoặc cung cấp footage gốc (`src`) + prompt yêu cầu Agent tự cắt ghép, thêm hiệu ứng (effect/transition/color/sub) và xuất thẳng ra file `.mp4` thành phẩm **không cần người dùng mở app chỉnh tay hay bấm Export**.

## 1. Nguyên tắc Cốt lõi (100% End-to-End Automated Render)
- **Giao thẳng file `.mp4` thành phẩm**: Không tạo project dở dang bắt người dùng tự mở app sửa tay hoặc tự bấm nút Export (trừ khi người dùng yêu cầu rõ).
- **Chủ động kiểm tra & tự cài công cụ**: Luôn kiểm tra trước OS (Windows / Linux CachyOS), GPU (AMD RX 6700 XT / NVIDIA RTX 3070 Ti) và các tool sẵn có (`ffmpeg`, `node`, `python`, `blender`, `aerender`). Thiếu tool nào thuộc stack đã chọn thì tự động cài đặt qua native package manager (`choco` elevated trên Windows, `pacman`/`paru` trên Arch/CachyOS).
- **Tránh tool khóa Export CLI**:
  - **CapCut PC**: Khóa không cho CLI tự Export (dù tạo được `draft_content.json` vẫn phải mở app bấm Export thủ công) -> **bỏ qua** cho workflow tự động 100%, chỉ dùng nếu người dùng chủ động muốn mở CapCut chỉnh thêm.
  - **DaVinci Resolve**: Python API điều khiển ngoài chỉ mở đầy đủ trên bản **Studio** (bản Free bị giới hạn).

## 2. 03 Stack Tự động Hóa 100% đến File `.mp4` Thành phẩm

| Ưu tiên | Stack / Công cụ | Khi nào dùng (Use Case) | Cách Agent tự chạy đến `.mp4` |
| :-: | :--- | :--- | :--- |
| **1 (Mặc định)** | **`FFmpeg` + `Remotion` (React/WebGL/Node.js) + `Python` (`librosa`, `faster-whisper`, `OpenCV`, `.ass`)** | Đa năng nhất, nhẹ, miễn phí 100%, cài trong 1 phút. Phù hợp: TikTok/Reels/Shorts, cắt ghép theo beat, zoom punch, camera shake, glitch, RGB split, flash, blur/motion blur, whip-pan transition, glow, speed ramp / slow-mo mượt (`minterpolate` / RIFE), LUT màu/film grain, chữ động kinetic & phụ đề karaoke nhảy theo nhịp, video demo sản phẩm/đồ án. | Dùng Python phân tích beat (`librosa`) + tách sub (`faster-whisper`) -> xử lý/ghép bằng `FFmpeg` + render hiệu ứng/motion graphics bằng `Remotion` -> xuất thẳng `.mp4` 60fps bằng hardware GPU encoder. |
| **2 (AMV / VFX nặng)** | **Adobe After Effects** (`afterfx.exe -r script.jsx` + `aerender.exe`) | Chuyên AMV, edit velocity giật giật, keyframe graph phức tạp, VFX nặng có plugin (Glow, Motion Tile, Directional Blur, Shake, Twixtor, Sapphire, RSMB). Yêu cầu máy đã cài sẵn After Effects. | Agent viết ExtendScript `.jsx` tự tạo comp, import `src`, cắt theo timestamp beat, đặt keyframe/effect -> chạy ngầm `aerender.exe` xuất thẳng `.mp4` (hoặc MOV -> FFmpeg nén `.mp4`). |
| **3 (3D / VFX miễn phí)** | **Blender Headless** (`blender -b -P script.py`) | Miễn phí 100%, cần 3D camera/text bay đè lên footage thật, ánh sáng VFX/Compositor node (Fog Glow/Bloom, Lens Distortion, Chromatic Aberration, Motion Blur) + Video Sequencer (VSE). | Agent viết Python API (`bpy`) dựng Compositor/VSE/3D -> chạy `blender -b` render GPU (AMD HIP / NVIDIA OptiX) ra thẳng `.mp4`. |

## 3. Cấu hình Tăng tốc GPU Theo Máy Cá Nhân (Cross-OS)
- **PC Windows (AMD Radeon RX 6700 XT)**:
  - FFmpeg hardware encode: `-c:v h264_amf` hoặc `-c:v hevc_amf` (fallback chất lượng cao: `libx264 -crf 18 -preset slow` nếu cần filter 10-bit / tương thích tuyệt đối).
  - Blender GPU backend: `HIP`.
- **Laptop Windows (NVIDIA RTX 3070 Ti)**:
  - FFmpeg hardware encode: `-c:v h264_nvenc -cq 19 -preset p5` hoặc `hevc_nvenc`.
  - Blender GPU backend: `OPTIX` / `CUDA`.
- **Linux / CachyOS**:
  - FFmpeg AMD VAAPI: `-vaapi_device /dev/dri/renderD128 -c:v h264_vaapi` (hoặc `libx264`).

## 4. Quy trình 05 Bước Khi Người Dùng Đưa `src` + Prompt
1. **Audit môi trường**: Kiểm tra `ffmpeg`, `ffprobe`, `node`, `python`, `blender`, `aerender` và chọn stack phù hợp nhất (mặc định Stack 1: `FFmpeg` + `Remotion` + `Python`). Cài ngay tool còn thiếu nếu cần.
2. **Phân tích footage gốc (`src`) & nhạc**:
   - Đọc độ phân giải, FPS, codec, thời lượng bằng `ffprobe`.
   - Xem trực tiếp nội dung cảnh trong footage bằng `read_file` (video frames) để chọn đúng đoạn đẹp, đúng nhân vật/hành động thay vì cắt mù theo thời gian.
   - Nếu có nhạc nền cần cắt theo nhịp: dùng Python `librosa` tự động trích xuất chính xác timestamp từng nhịp beat / drop.
3. **Dựng & áp hiệu ứng theo prompt**:
   - Lên timeline chính xác đến từng frame (60fps chuẩn mượt), áp dụng chuyển cảnh, speed ramp, camera shake/zoom punch, color grade, glow/glitch, chữ động / phụ đề UTF-8 NFC (font hỗ trợ đầy đủ tiếng Việt như `Segoe UI` / `Be Vietnam Pro` / `Montserrat`, tránh vỡ dấu/tofu).
4. **Render ra `.mp4` thành phẩm**:
   - Encode chuẩn tương thích mọi thiết bị (`yuv420p`, `aac 192k–320k`, `+faststart`), lưu gọn trong thư mục output rõ ràng.
5. **Visual QA bắt buộc (Soi kết quả trước khi bàn giao)**:
   - Trích các frame quan trọng (mở đầu, chuyển cảnh, đỉnh beat, đoạn có chữ/sub, kết thúc) hoặc đọc trực tiếp video thành phẩm bằng `read_file` để tự kiểm tra trực quan: không đen khung, không lệch nhạc/nhịp, không lỗi font tiếng Việt, không cháy sáng quá mức. Nếu có lỗi, tự sửa và render lại ngay trước khi trả link `file:///` cho người dùng.
