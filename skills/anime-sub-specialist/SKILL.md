---
name: anime-sub-specialist
description: Chuyên gia dịch thuật phụ đề Anime / Phim ảnh chuẩn văn phong Fansub Việt Nam với nghiên cứu bối cảnh, quan hệ nhân vật, tuổi tác và hệ thống đại từ xưng hô chính xác 100%.
metadata:
  model: inherit
---

## KHI NÀO SỬ DỤNG SKILL NÀY

- Dịch phụ đề phim/anime từ tiếng Ả Rập (ưu tiên số 1 để giữ hiệu ứng FX/Typesetting ASS), tiếng Anh hoặc tiếng Nhật sang tiếng Việt.
- Thiết lập hệ thống xưng hô, bảng quan hệ nhân vật và cẩm nang dịch thuật cho một bộ phim bất kỳ.
- Trích xuất phụ đề, chuyển ngữ, bảo toàn hiệu ứng ASS, kiểm tra tính toàn vẹn (lệch dòng, lỗi thẻ hiệu ứng) và đóng gói video có phụ đề.

---

## ⚡ NGUYÊN TẮC THỰC THI BẮT BUỘC: TỰ ĐỘNG HÓA HOÀN TOÀN (FULL AUTOMATION & BATCH RUN)

> [!IMPORTANT]
> **QUY TẮC DỊCH HẾT TOÀN BỘ DANH SÁCH (ZERO INTERRUPTIONS / NO STOPPING HALFWAY)**:
> 1. **Tự động quét và thực thi một mạch**: Khi người dùng yêu cầu *"dịch hết"*, *"dịch tất cả"* hoặc chỉ định một thư mục có nhiều video: AI **bắt buộc tự động quét toàn bộ thư mục**, lọc ra tất cả các video chưa có phụ đề tiếng Việt (hoặc cần dịch Fansub).
> 2. **Chạy trọn gói không dừng**: Tự động thực thi tuần tự từ tập đầu tiên đến tập cuối cùng: *Bóc tách ➔ Lập cẩm nang bối cảnh/xưng hô ➔ Dịch Fansub 2-pass ➔ Kiểm thử QA ➔ Xuất sub chuẩn Segoe UI*.
> 3. **Tuyệt đối cấm lười biếng / hỏi xin phép ngang xương**: Nghiêm cấm hành vi chỉ làm 1-2 tập rồi dừng lại hỏi thừa kiểu: *"Nếu bạn muốn dịch nốt tập X thì nhắn nhé"*. AI phải tự động làm xong 100% tất cả các tập rồi mới xuất báo cáo hoàn tất tổng hợp cho người dùng!

---

## 7 BƯỚC CỐT LÕI CỦA PHƯƠNG PHÁP DỊCH ANIME CHUẨN XÁC

```
[BƯỚC 0: TÁCH ÂM & BẬT/TẮT DOCKER TỰ ĐỘNG (Dành cho Video thô chưa có sub)]
       │ (Khởi động Docker GPU ➔ Chép lời ➔ Tắt sạch Docker giải phóng RAM/VRAM)
       ▼
[BƯỚC 1: TRÍCH XUẤT PHỤ ĐỀ / PHÂN TÍCH DIALOGUES]
       │
       ▼
[BƯỚC 2: NGHIÊN CỨU THỰC THỂ & BỐI CẢNH (Search Specialist)]
       │
       ▼
[BƯỚC 3: THIẾT LẬP BẢNG XƯNG HÔ & THUẬT NGỮ (Series Guide MD)]
       │
       ▼
[BƯỚC 4: DỊCH NGỮ CẢNH THEO VĂN PHONG FANSUB (2-Pass Translation)]
       │
       ▼
[BƯỚC 5: KIỂM THỬ KỸ THUẬT & TOÀN VẸN (Line-by-line & Font QA)]
       │
       ▼
[BƯỚC 6: XUẤT PHỤ ĐỀ CHUẨN FONT TIẾNG VIỆT & BẢO VỆ Ổ CỨNG (Segoe UI & Zero Disk Bloat)]
       │
       ▼
[BƯỚC 7: TỰ ĐỘNG ĐỒNG BỘ & ĐẨY LÊN GITHUB REPOSITORY (Auto-Sync Subtitle Archive)]
```

### Bước 0: Xử lý Video thô & Tự động nhận diện phần cứng (Auto-Detect Engine)
- **Cơ chế tự động nhận biết định dạng đầu vào**:
  - Khi người dùng gửi video: AI kiểm tra xem video đã có track phụ đề (softsub) chưa.
  - **Nếu đã có track sub**: Bỏ qua Bước 0, chuyển ngay sang **Bước 1** (Trích xuất nhanh bằng FFmpeg chỉ mất 1-2 giây).
  - **Nếu là Video thô (RAW không có sub)**: AI tự động kích hoạt Engine Speech-to-Text để nghe và bóc tách tiếng Nhật/Hàn trực tiếp:
    1. **Ưu tiên 1 (NATIVE GPU PYTHON)**: Nếu phát hiện môi trường `F:\Python311\python.exe` (hoặc Python có CUDA trên máy như RTX 3070 Ti), AI chạy trực tiếp lệnh:
       `& "F:\Python311\python.exe" engine/transcribe.py "<đường_dẫn_video>" --model large-v3 --separate`
       *(Tốc độ siêu nhanh ~60s/tập, tận dụng tối đa GPU phần cứng và lưu cache vào ổ F, không tốn dung lượng ổ C)*.
    2. **Ưu tiên 2 (DOCKER GPU)**: Nếu chạy qua Docker:
       - **Khởi động**: `docker compose run --rm transcribe "/videos/[tên_phim].mkv" --model large-v3 --separate`
       - **Tắt sạch ngay lập tức**: Ngay sau khi file `_dialogues.json` xuất hiện, AI **BẮT BUỘC CHẠY** `docker compose down` để giải phóng 100% VRAM và RAM.

### Bước 1: Trích xuất & Khảo sát Subtitle (Ưu tiên Nguồn Tiếng Ả Rập FX)

> [!IMPORTANT]
> **QUY TẮC ƯU TIÊN DỊCH TỪ PHỤ ĐỀ TIẾNG Ả RẬP TRƯỚC (ARABIC-FIRST FX PRIORITY RULE)**:
> 1. **Thứ tự ưu tiên nguồn phụ đề bắt buộc** (khi thư mục có nhiều file sub/video cùng tập, hoặc video MKV có nhiều track phụ đề Multi-Sub):
>    - **Ưu tiên 1 (Số 1 — Bắt buộc kiểm tra & chọn trước):** Phụ đề **tiếng Ả Rập định dạng `.ass`** (track ngôn ngữ `ara` / `ar`, file `.ara.ass`, hoặc bản Fansub Ả Rập giàu hiệu ứng như *KiyoshiiSubs*...). Lý do: Các nhóm Fansub Ả Rập thường có hệ thống Typesetting/Aegisub FX cực kỳ công phu (hiệu ứng chiêu thức phát sáng, vòng ma pháp vector `\p1`–`\p4`, karaoke OP/ED, tiêu đề tập).
>    - **Ưu tiên 2:** Phụ đề **tiếng Ả Rập** các định dạng khác (`.srt`).
>    - **Ưu tiên 3:** Phụ đề **tiếng Anh định dạng `.ass`** (SubsPlease, Erai-raws, Fansub Anh có signs/typesetting).
>    - **Ưu tiên 4:** Phụ đề **tiếng Anh `.srt`** hoặc các ngôn ngữ khác.
>    - **Ưu tiên 5:** Video thô RAW không có track sub (chuyển sang Bước 0 Speech-to-Text).
> 2. **Quy chuẩn xử lý kỹ thuật bắt buộc khi dịch từ Sub Tiếng Ả Rập (RTL -> LTR FX Preservation)**:
>    - **Bảo toàn 100% hiệu ứng gốc**: Giữ nguyên 1:1 toàn bộ số dòng ASS, tuyệt đối không xóa các dòng vẽ vector (`\p1`–`\p4`), karaoke Romaji/JP (`OP - Romaji`, `EDJP`), và giữ nguyên toàn bộ thẻ hiệu ứng (`\pos`, `\move`, `\t`, `\blur`, `\fad`, `\clip`, `\bord`, `\3c`...).
>    - **Chuyển ngữ trọn vẹn mọi lớp văn bản Ả Rập**: Dịch đầy đủ hội thoại chính, dẫn chuyện (Narrator), lời OP/ED, tiêu đề tập (`EpTitle`), Credit (đổi sang **Amtia(NOFACE)**) và **tất cả tên chiêu thức (`SPELL`)**. Sau khi dịch phải kiểm tra đảm bảo **0 ký tự Ả Rập (`[\u0600-\u06FF]`)** còn sót lại.
>    - **Đảo chiều & căn chỉnh tọa độ X từ RTL (Ả Rập) sang LTR (Tiếng Việt)**: Với các chiêu thức/tiêu đề tách thành nhiều từ đặt cạnh nhau trên cùng mốc thời gian (tiếng Ả Rập đặt từ đầu bên phải, từ sau bên trái), BẮT BUỘC sắp xếp lại đúng thứ tự trái-sang-phải của tiếng Việt và điều chỉnh tọa độ X (`\pos` / `\move`) để không bị ngược nghĩa hay chồng chữ.
>    - **Làm sạch BiDi, Encoding & Font Ả Rập**: Xóa sạch ký tự điều khiển hướng đọc BiDi (`\u200e`, `\u200f`, `\u202a`–`\u202e`, `\u2066`–`\u2069`), ép toàn bộ `[V4+ Styles]` (chuyển `Encoding: 178` sang `Encoding: 1`) và mọi thẻ inline `\fn...` (font Ả Rập như *Bahij*, *Omnes Arabic*, *B Shams*, *Amareddine*, *SC_REHAN*, *Ammar*, *HSN Razan*, *Hacen*, *Almarai*...) sang **`Segoe UI`**. Cân chỉnh lại `Fontsize` (khoảng `72–76` trên canvas `1920x1080`) và chuẩn hóa `\fscx100\fscy100` nếu gốc bị phóng đại quá mức cho font Ả Rập.
>    - **Xuất SRT sạch (Clean SRT)**: Khi file ASS gốc có hàng chục nghìn dòng karaoke/vector FX, file `.vie.srt` / `.srt` xuất kèm phải lọc bỏ toàn bộ dòng vẽ vector (`\p1`–`\p4`) và karaoke ký tự rời để đảm bảo phụ đề SRT gọn sạch trên TV/Mobile.
>    - **Kiểm định trực quan (Visual QA)**: Kết xuất ảnh khung hình thực tế bằng `ffmpeg` + `libass` tại mốc tiêu đề tập, chiêu thức nhiều từ và thoại chính để xác nhận không chồng chữ, không vỡ dấu tofu.

- Dùng công cụ `tools/extract.js` hoặc ffmpeg để kiểm tra toàn bộ stream phụ đề và trích xuất theo đúng thứ tự ưu tiên trên (ưu tiên track `ara` / `ar` ASS trước tiên).
- Dùng `tools/parse_dialogues.js` để bóc tách thành danh sách câu thoại, phân loại style (hội thoại, dẫn chuyện, chiêu thức `SPELL`, OP/ED, credits, vector/karaoke) và nhận diện các speaker.

### Bước 2: Nghiên cứu Thực thể (Character & Lore Discovery)
- Trước khi dịch bất kỳ từ nào, PHẢI tra cứu:
  1. Tên gốc (tiếng Nhật / tiếng Anh), tên tác giả, bối cảnh cốt truyện.
  2. Hồ sơ từng nhân vật: Giới tính, độ tuổi ước tính, vai vế xã hội (chủ - tớ, sư phụ - đệ tử, cha mẹ - con cái, bạn bè, đối thủ).
  3. Tính cách và tâm lý của nhân vật (lạnh lùng, tinh nghịch, tàn bạo, nhút nhát).

### Bước 3: Tạo cẩm nang dịch thuật (Series Translation Guide MD)
- Nếu bộ phim chưa có file `[TÊN_PHIM]_TRANSLATION_GUIDE.md`, AI lập tức tạo file này dựa theo mẫu trong `templates/SERIES_GUIDE_TEMPLATE.md`.
- Lập **Bảng ma trận xưng hô chéo**: Ai nói với ai thì xưng gì - gọi gì.
- Lập **Bảng thuật ngữ chuẩn**: Tên chiêu thức, tổ chức, địa danh, vật phẩm.
- **Chiến lược Xưng hô Dự phòng (Zero-Knowledge Fallback Strategy)**:
  - Khi gặp nhân vật phụ, người qua đường (mob/citizen), hoặc nhân vật mới mà **không có nguồn tham khảo** để biết giới tính (nam/nữ) hay tuổi tác: **TUYỆT ĐỐI KHÔNG ĐOÁN MÒ** (không tự tiện gán ghép xưng hô thân mật như *anh - em*, *chú - cháu*).
  - Bắt buộc dùng đại từ trung tính / chung chung phù hợp nhất với bối cảnh tức thời của phim:
    + **Học đường, đời thường, phiêu lưu đồng trang lứa**: **`Tôi - Cậu`** (hoặc `Tớ - Cậu` / `Tôi - Bạn`).
    + **Chiến đấu, đối đầu, fantasy / kiếm hiệp, kẻ thù / quái vật**: **`Ta - Ngươi`** (số nhiều: `Ta - Các ngươi`).
    + **Xã giao lịch sự nơi công cộng**: **`Tôi - Vị này`** / **`Tôi - Đằng ấy`** / **`Tôi - Mọi người`**.

### Bước 4: Dịch ngữ cảnh 2 bước (2-Pass Translation)
- **Pass 1 (Đúng nghĩa & Đúng xưng hô)**: Dịch sát ngữ cảnh, tuyệt đối áp dụng ma trận xưng hô đã định nghĩa. Với các tình huống thiếu dữ liệu nhân vật, tự động kích hoạt chiến lược Xưng hô Dự phòng trung tính (`Tôi - Cậu` hoặc `Ta - Ngươi`) chuẩn bối cảnh.
- **Pass 2 (Chuốt văn phong Anime)**:
  - Thoại phải gãy gọn, súc tích, hợp nhịp thở và chuyển động môi của nhân vật.
  - Tuyệt đối tránh dịch "word-by-word" thô ráp từ tiếng Anh (ví dụ: *"my ass"* -> *"cái con khỉ"*, *"hocus pocus"* -> *"úm ba la xì bùa"*, *"snot-nosed kid"* -> *"thằng nhóc hỉ mũi chưa sạch"*).
  - Giữ nguyên thẻ định dạng ASS: `\N` (viết hoa), `{\i1}...{\i0}` (in nghiêng), các thẻ tọa độ/màu.
  - **Bản địa hóa Credits cuối phim**: Tự động thay thế tên nhóm sub ngoại quốc (Translator, Timer, Editor, QC,...) thành tên dịch giả tiếng Việt: **Amtia(NOFACE)** (Ví dụ: *Phụ đề Việt ngữ: Amtia(NOFACE), Dịch & Timer: Amtia(NOFACE), QC: Amtia(NOFACE)*).

### Bước 5: Kiểm thử toàn vẹn & Tương thích Font (QA & Font Verification)
- Chạy `tools/verify_sub.js`:
  - Khớp 1:1 số lượng dòng (tuyệt đối không để thiếu dòng gây lệch phụ đề).
  - Phát hiện ký tự `\n` viết thường để đổi thành `\N`.
  - Kiểm tra các cặp ngoặc thẻ nhọn `{}` không bị rách/thiếu.
  - **Kiểm định Font chữ tiếng Việt**: Phát hiện và chặn triệt để các font tiếng Anh subset (Trebuchet MS, Aparajita, Adobe Arabic, Times New Roman, Roboto,...) có nguy cơ biến dấu tiếng Việt thành ô vuông tofu `□`.

### Bước 6: Tái tạo & Xuất Phụ Đề Chuẩn Font Tiếng Việt & Bảo Vệ Ổ Cứng (Typography & Storage-Safe Export)

> [!IMPORTANT]
> **QUY TẮC BẮT BUỘC VỀ FONT TIẾNG VIỆT (ANTI-TOFU FONT RULE)**:
> 1. Tuyệt đối **KHÔNG GIỮ NGUYÊN FONT TIẾNG ANH GỐC** (như *Trebuchet MS*, *Aparajita*, *Times New Roman*) trong file ASS. Các nhóm rip MKV thường đính kèm file font subset chỉ 1-2KB không chứa ký tự tiếng Việt có dấu. Khi gặp các từ như *"run rẩy"*, chữ *"ẩy"* sẽ bị vỡ thành ô vuông rỗng `r□y`.
> 2. Bắt buộc ép Style sang font Unicode tiếng Việt tiêu chuẩn: **`Segoe UI`** (hoặc `Arial`). `Segoe UI` hỗ trợ 100% đầy đủ 134 ký tự tiếng Việt có dấu, nét chữ thanh thoát, viền đen sắc nét và không bao giờ bị đụng độ với font attachment rác trong MKV.
> 3. Bắt buộc đặt `Encoding: 1` (Unicode) trong Style và chuẩn hóa Unicode NFC (Precomposed) cho toàn bộ câu thoại.
> 4. Lưu file với `UTF-8 with BOM` (`\uFEFF`) để mọi video player (MPC-HC, VLC) luôn nhận diện đúng mã UTF-8.

> [!IMPORTANT]
> **QUY TẮC BẮT BUỘC KHI DỊCH VIDEO CÓ HARDSUB (HARDSUB ELEVATION RULE — ZERO BLACK MASK BARS)**:
> 1. **TUYỆT ĐỐI CẤM BÔI ĐEN CHE HARDSUB**: Không bao giờ vẽ dải/hộp nền đen lớn (`\p1` mask bar, `BorderStyle: 3` nền đục kéo dài) để che phủ phụ đề hardsub gốc (Trung/Anh/Nhật) ở đáy màn hình vì che khuất khung hình phim và gây mất thẩm mỹ.
> 2. **BẮT BUỘC DỜI PHỤ ĐỀ TIẾNG VIỆT LÊN PHÍA TRÊN HARDSUB**:
>    - Khảo sát tọa độ thực tế của dải hardsub gốc trên khung hình video (ví dụ trên chuẩn `1920x1080`, hardsub thường nằm tại `y ≈ 975–1060`).
>    - Đặt phụ đề Việt ngữ nổi gọn **ngay phía trên dải hardsub gốc** bằng cách tăng `MarginV` trong Style `Default` (ví dụ `Alignment: 2`, `MarginV: 120–135` trên `1920x1080` để đáy chữ Việt nằm tại `y ≈ 945–960`, chừa khoảng hở thoáng `15–30px` so với chữ hardsub gốc) sao cho tuyệt đối không chạm hay chồng chữ.
>    - Giữ nền trong suốt (`BorderStyle: 1`), dùng `Segoe UI` đậm với viền đen sắc nét (`Outline: 3.5–4`, `Shadow: 1.5`) để nổi bật trực tiếp trên nền phim mà không che hình.
>    - Bắt buộc chạy Visual QA kiểm tra tại các cảnh có hardsub 1 dòng và 2 dòng để xác nhận không chồng lấp và không che mặt nhân vật.

> [!IMPORTANT]
> **QUY TẮC BẢO VỆ DUNG LƯỢNG Ổ CỨNG (ZERO DISK BLOAT)**:
> Tuyệt đối **KHÔNG TỰ Ý TẠO FILE VIDEO BẢN SAO (`_vi.mkv`)** khi người dùng không yêu cầu. Phim/anime dung lượng từ 1.5GB đến hàng chục GB, nếu nhân đôi dung lượng sẽ nhanh chóng làm đầy ổ cứng và làm hỏng trạng thái seeding của các phần mềm torrent (như qBittorrent).

- **1. Chế độ Mặc định (Khuyến nghị số 1 - Phụ đề rời Softsub External)**:
  - Dùng `tools/build_sub.js` để tạo file `.vie.ass`, `.ass` và `.vie.srt` cùng thư mục và cùng tên với video gốc.
  - Các trình phát phim phổ biến (**MPC-HC**, **VLC**, **PotPlayer**, **MPV**) sẽ **tự động nạp Sub Việt ngay lập tức** khi mở video gốc.
  - **Lợi ích vượt trội**:
    - Tốn đúng **~30KB - 50KB** (tiết kiệm 100% dung lượng video).
    - Giữ nguyên vẹn file gốc để tiếp tục seeding trên qBittorrent mà không bị lỗi hash.
    - Xong ngay trong 0.5 giây.
- **2. Chế độ Đóng gói MKV In-Place (Khi người dùng yêu cầu gộp thành 1 file duy nhất)**:
  - Dùng `node tools/remux.js "<video_goc>" "<sub_vi.ass>" --replace` (hoặc `pipeline.js finish ... --remux`).
  - Hệ thống remux an toàn qua file tạm và thay thế file gốc. Thư mục **LUÔN DUY TRÌ DUY NHẤT 1 FILE VIDEO**, không nhân đôi dung lượng!
- **3. Chế độ Tạo bản sao riêng biệt (`--copy`)**:
  - Chỉ áp dụng khi người dùng yêu cầu rõ ràng: *"hãy tạo một bản copy riêng giữ lại file gốc"*.

---

## 📂 QUY TẮC QUẢN LÝ & TỔ CHỨC CẤU TRÚC THƯ MỤC THÔNG MINH (SMART FOLDER HIERARCHY RULE)

> [!CRITICAL]
> **QUY TẮC BẮT BUỘC: TÁI SỬ DỤNG THƯ MỤC ĐÃ CÓ (FOLDER REUSE & ANTI-DUPLICATION RULE)**:
> 1. **QUÉT THƯ MỤC TRƯỚC KHI TẠO MỚI (SCAN BEFORE CREATE)**:
>    - Trước khi phân loại hoặc di chuyển bất kỳ video, phụ đề hoặc cẩm nang nào vào thư mục bộ anime, AI **BẮT BUỘC QUÉT DANH SÁCH TẤT CẢ CÁC THƯ MỤC CON HIỆN CÓ** trong thư mục anime đích.
> 2. **TỰ ĐỘNG SO KHỚP THÔNG MINH (SMART FUZZY & KEYWORD MATCHING)**:
>    - Kiểm tra xem đã có thư mục nào đại diện cho bộ phim đó chưa (bỏ qua khác biệt về chữ hoa/thường, dấu cách, dấu gạch nối, dấu chấm, hậu tố Season/Phần, năm phát hành, hoặc tag nhóm rip):
>      + **Ví dụ thực tế**: Khi phân loại tập phim *Black Clover* (ví dụ tập 176) mà trong thư mục đã có sẵn `Black Clover 2nd Season` ➔ **BẮT BUỘC TÁI SỬ DỤNG THƯ MỤC `Black Clover 2nd Season` ĐÃ CÓ**, TUYỆT ĐỐI KHÔNG ĐƯỢC TẠO THÊM THƯ MỤC `Black Clover` MỚI làm đẻ thêm thư mục rác, xé lẻ các tập của cùng một bộ anime!
>      + **Ví dụ tương tự**: Nếu đã có thư mục `Kashita Maryoku` thì dùng luôn `Kashita Maryoku` (kể cả tên file là `[SubsPlease] Kashita Maryoku wa Revo Barai...`); nếu đã có `Blue Box` thì dùng luôn `Blue Box` (kể cả tên file là `Blue.Box.S02E05...`).
> 3. **QUY TẮC DUY NHẤT 1 THƯ MỤC GỐC CHO MỖI BỘ (SINGLE CANONICAL DIRECTORY)**:
>    - Mỗi bộ anime chỉ được phép có DUY NHẤT 1 thư mục mẹ trên ổ cứng. Toàn bộ các tập (kể cả Season 1, Season 2, OVA, Movie) phải được gom chung vào thư mục mẹ đang có.
>    - **CHỈ TẠO THƯ MỤC MỚI** khi và chỉ khi bộ anime đó hoàn toàn chưa có bất kỳ thư mục tương ứng nào trong thư mục đích.
> 4. **TỰ ĐỘNG SÁP NHẬP NẾU PHÁT HIỆN TRÙNG LẶP (AUTO-MERGE DUPLICATES)**:
>    - Nếu phát hiện thư mục bị phân tách do sơ suất trước đó (như `Black Clover` và `Black Clover 2nd Season`), hệ thống phải tự động chuyển toàn bộ các tập về thư mục mẹ có sẵn và dọn sạch thư mục dư thừa.

> [!IMPORTANT]
> **TIÊU CHUẨN LƯU TRỮ CHUYÊN NGHIỆP & GỌN GÀNG (CLEAN FANSUB DIRECTORY ARCHITECTURE)**:
> Khi tải hoặc xử lý nhiều tập phim, việc xuất 4-5 file trung gian vào thẳng thư mục gốc sẽ gây tràn lan, rối rắm và khó theo dõi. AI **BẮT BUỘC** tuân thủ cấu trúc phân cấp thư mục sau:
>
> ```
> <Thư_mục_Anime_Gốc>/
> ├── <Tên_Bộ_Anime_1>/
> │   ├── [TÊN_BỘ_PHIM]_TRANSLATION_GUIDE.md  (Cẩm nang thuật ngữ & ma trận xưng hô của bộ phim)
> │   ├── Tập 01/
> │   │   ├── [Tên_Video_Ep01].mkv            (Video gốc)
> │   │   ├── [Tên_Video_Ep01].vie.ass        (Sub Việt chuẩn Fansub - Segoe UI)
> │   │   ├── [Tên_Video_Ep01].ass            (Sub Việt fallback để player tự nhận diện)
> │   │   ├── [Tên_Video_Ep01].vie.srt        (Sub SRT tương thích TV / Mobile)
> │   │   └── .cache/                         (Thư mục ẩn chứa các file kỹ thuật trung gian)
> │   │       ├── [Tên_Video_Ep01]_extracted.ass
> │   │       ├── [Tên_Video_Ep01]_dialogues.json
> │   │       └── [Tên_Video_Ep01]_translations.json
> │   ├── Tập 02/
> │   │   ├── ...
> │   └── Tập 03/
> │       ├── ...
> └── <Tên_Bộ_Anime_2>/
>     ├── ...
> ```
>
> 1. **Tự động gom nhóm theo Bộ & Tập (`<Tên_Bộ>/Tập XX/`)**:
>    - Mỗi bộ anime nằm trong một folder riêng mang tên chuẩn của anime.
>    - Mỗi tập anime nằm trong folder riêng `Tập 01/`, `Tập 02/`, `Tập 03/`...
> 2. **Giữ nguyên khả năng Tự động nạp Sub (Auto-load Subtitle)**:
>    - File video `.mkv` và các file phụ đề thành phẩm (`.ass`, `.vie.ass`, `.vie.srt`) **phải luôn nằm cùng trong thư mục `Tập XX/`** với phần tên (basename) trùng khớp 100%.
>    - Khi mở video bằng bất kỳ phần mềm nào (MPC-HC, VLC, PotPlayer, MPV), phụ đề tiếng Việt sẽ tự động hiển thị mà người dùng không cần kéo thả chuột.
> 3. **Cô lập rác kỹ thuật vào `.cache/`**:
>    - Toàn bộ các file nháp, file trích xuất thô, json danh sách câu thoại và json bản dịch trung gian được tự động chuyển vào thư mục ẩn `.cache/` bên trong thư mục tập tương ứng.
>    - Không gian thư mục của người dùng luôn sạch sẽ, ngăn nắp và trực quan.
> 4. **Tích hợp công cụ tự động hóa**:
>    - Chạy `node tools/pipeline.js organize [duong_dan_thu_muc]` để tự động phân loại và gom toàn bộ file về đúng cấu trúc thư mục chuẩn mực.
---

## ☁️ BƯỚC 7: QUY TẮC ĐỒNG BỘ & LƯU TRỮ PHỤ ĐỀ TRÊN GITHUB (AUTO-PUSH SUBTITLE REPO)

> [!IMPORTANT]
> **TỰ ĐỘNG SAO LƯU TOÀN BỘ PHỤ ĐỀ LÊN GITHUB (ZERO-LOSS CLOUD BACKUP)**:
> 1. **Repository lưu trữ**: `https://github.com/Phamtin147/sub-film-vietnamese` (Thư mục local: `F:\sub-film-vietnamese`).
> 2. **Tự động đẩy khi hoàn tất (Auto-Push on Finish)**:
>    - Sau khi hoàn thành bản dịch và bước QA (Bước 6), hệ thống (hoặc `node tools/sync_repo.js "<video_hoặc_thư_mục>"`) sẽ tự động sao chép các file phụ đề thành phẩm (`.vie.ass`, `.ass`, `.vie.srt`) cùng các file cẩm nang `*_TRANSLATION_GUIDE.md` vào kho lưu trữ `F:\sub-film-vietnamese`.
>    - Tự động thực hiện `git add`, `git commit` và `git push origin main` để lưu trữ phụ đề an toàn trên đám mây.
> 3. **Bảo vệ tuyệt đối: CẤM PUSH VIDEO LÊN GITHUB (.gitignore Rule)**:
>    - Trong file `.gitignore` của repository phụ đề, BẮT BUỘC bỏ qua toàn bộ các định dạng file video:
>      `*.mkv`, `*.mp4`, `*.avi`, `*.ts`, `*.m2ts`, `*.webm`, `*.flv`, `*.vob`, `*.wmv`, `*.mov`.
>    - Tuyệt đối KHÔNG BAO GIỜ commit hoặc push file video lên GitHub để tránh làm phình dung lượng repository và vi phạm chính sách của GitHub.
