---
trigger: model_decision
description: "Apply whenever translating, timing, editing, remuxing, or QA-checking Anime or movie Vietnamese subtitles (.ass, .srt, VietSub, fansub): pronoun rules, localization, Amtia(NOFACE) credits, anti-tofu Segoe UI font, UTF-8 BOM/NFC, and full batch automation."
---

# BỘ QUY TẮC DỊCH THUẬT ANIME TIẾNG VIỆT (ANIME SUB RULES)

Tài liệu này định nghĩa các nguyên tắc vàng để bản dịch phụ đề anime đạt chất lượng fansub chuyên nghiệp, tự nhiên và giàu cảm xúc.

---

## 1. NGUYÊN TẮC ĐẠI TỪ XƯNG HÔ (PRONOUN RULES)

Tiếng Anh chỉ có *I - You*, nhưng tiếng Việt có hệ thống đại từ phong phú phụ thuộc vào: **Tuổi tác, Quan hệ, Thân - Sơ, Tôn - Ti, và Trạng thái tâm lý**.

### 1.1. Quan hệ Bạn bè / Đồng trang lứa (Teens / Young Adults)
* **Bình thường / Thân thiện**: `Tôi - Cậu`, `Tớ - Cậu`, `Mình - Bạn`.
  * *Lưu ý*: Với anime hành động/fantasy shounen, `Tôi - Cậu` là phong cách chuẩn mực nhất giữa nam - nữ chính khi chưa yêu đương.
* **Bạn thân chí cốt cùng giới nam**: `Tôi - Cậu` hoặc `Tao - Mày` (nếu hoàn cảnh thân thiết bỗ bã kiểu học sinh nghịch ngợm/đầu gấu).
* **Anh em họ / Kết nghĩa**: `Anh - Em`, `Chị - Em`.

### 1.2. Quan hệ Gia đình & Thầy trò
* **Cha mẹ - Con**: `Cha/Bố/Mẹ - Con`. Tuyệt đối không dùng `Tôi - Cậu` khi phụ mẫu nói chuyện với con cái.
* **Sư phụ - Đệ tử**: `Sư phụ - Đệ tử` hoặc `Ta - Con / Ngươi`.
* **Người già / Quản gia với Con cháu / Chủ nhân**:
  * Người già với chủ nhân hoàng tộc: `Lão/Thần - Công chúa/Thiếu chủ/Người`.
  * Trẻ con với người già: `Cháu - Ông/Bà/Bác`.

### 1.3. Quan hệ Thống trị / Cấp bậc Quân đội
* **Lãnh chúa / Tướng lĩnh với Quân lính**: `Ta - Các ngươi / Ngươi`.
* **Cấp dưới với Chủ tướng**: `Thuộc hạ / Tôi - Đại nhân [Tên] / Tướng quân / Chúa công` (tương ứng *-sama* trong tiếng Nhật).

### 1.4. Nhân vật Phản diện / Thực thể Siêu nhiên
* **Thực thể quỷ dữ / Mặt nạ / Quái vật**: `Ta - Ngươi / Lũ sâu bọ / Nhóc con`.
* **Thái độ khinh bỉ, ngạo nghễ**: Tránh dùng đại từ ngang hàng, luôn thể hiện uy quyền đè nén.

### 1.5. Đổi đại từ theo Biến chuyển Tâm lý (Emotional Shift)
* Khi nhân vật nổi giận hoặc tuyên chiến: Có thể chuyển từ `Tôi - Cậu` sang `Tôi - Anh/Cô` hoặc `Tao - Mày` để nhấn mạnh kịch tính.
* Khi hấp hối, giãi bày tình cảm: Chuyển sang ngữ điệu dịu dàng, mềm mại hơn.

### 1.6. Quy tắc Xưng hô khi KHÔNG CÓ DỮ LIỆU THAM KHẢO (Zero-Knowledge / Fallback Pronouns)
Khi gặp nhân vật phụ, người qua đường (Citizen, Mob, Soldier, Stranger, Mysterious voice), hoặc nhân vật mới mà:
* Không có nguồn tra cứu / Wiki / Fandom để biết giới tính (nam hay nữ) hoặc tuổi tác.
* Không rõ vai vế xã hội hoặc quan hệ chính xác giữa các bên.
-> **TUYỆT ĐỐI KHÔNG ĐOÁN MÒ**: Cấm tự ý gán ghép xưng hô thân mật kiểu gia đình/tình cảm (*anh - em*, *chú - cháu*, *chị - em*) khi chưa rõ giới tính hay tuổi tác thật sự.
-> **BẮT BUỘC DÙNG ĐẠI TỪ TRUNG TÍNH / CHUNG CHUNG PHÙ HỢP VỚI BỐI CẢNH TỨC THỜI CỦA PHIM**:
* **Bối cảnh Hiện đại, Đời thường, Học đường, Phiêu lưu đồng trang lứa (Casual / Modern / Peers)**:
  * Dùng: **`Tôi - Cậu`** (hoặc `Tớ - Cậu` / `Tôi - Bạn`).
  * Đây là cặp đại từ an toàn tuyệt đối, dùng được cho cả nam lẫn nữ, không sợ bị nhầm lẫn giới tính.
* **Bối cảnh Chiến đấu, Đối đầu, Cổ trang, Kiếm hiệp, Huyền huyễn / Fantasy, Quái vật / Kẻ thù (Battle / Fantasy / Adversarial)**:
  * Dùng: **`Ta - Ngươi`** (số nhiều: `Ta - Các ngươi`, hoặc `Ngươi - Ta`).
  * Phù hợp trọn vẹn với không khí giao chiến hoặc đối thoại giữa hai phe khi chưa biết danh tính đối phương.
* **Bối cảnh Xã giao lịch sự, Tiếp xúc người lạ nơi công cộng (Polite / Stranger / Public)**:
  * Dùng: **`Tôi - Vị này`**, **`Tôi - Đằng ấy`**, hoặc **`Tôi - Mọi người`** (với đám đông).

---

## 2. NGUYÊN TẮC BẢN ĐỊA HÓA CÂU TỪ (LOCALIZATION RULES)

1. **Tuyệt đối không dịch dập khuôn từ vựng tiếng Anh (Literal Translation)**:
   * ❌ *"The pain is proof you're alive, my ass"* -> ❌ *"Nỗi đau là bằng chứng bạn còn sống, cái mông tôi"*
   * ✅ Dịch chuẩn: *"\"Cơn đau là minh chứng cậu vẫn còn sống\" cái con khỉ."*
   * ❌ *"Hocus pocus, abracadabra"* -> ❌ *"Hô-cớt pô-cớt"*
   * ✅ Dịch chuẩn: *"Úm ba la, xì bùa."*
   * ❌ *"Not bad for a snot-nosed kid"* -> ❌ *"Không tệ cho một đứa trẻ mũi nhầy"*
   * ✅ Dịch chuẩn: *"Cũng khá đấy, thằng nhóc hỉ mũi chưa sạch."*
   * ❌ *"Slake my boredom"* -> ❌ *"Làm dịu sự chán nản của tôi"*
   * ✅ Dịch chuẩn: *"Hãy xua tan sự buồn chán của ta. Hãy làm dịu cơn khát của ta đi!"*
2. **Khẩu ngữ & Nhịp điệu (Flow & Brevity)**:
   * Phụ đề chỉ xuất hiện trên màn hình 1.5 – 3 giây. Câu dịch phải gãy gọn, dễ đọc lướt, không làm người xem mỏi mắt.
   * Ngắt dòng hợp lý bằng `\N` tại các quãng nghỉ ngắt ý tự nhiên, không ngắt đôi một cụm từ ghép (ví dụ: `vương\Nquốc` là sai, phải ngắt cả cụm `vương quốc\Nnày`).

---

## 3. KỸ THUẬT XỬ LÝ ĐỊNH DẠNG ASS / SRT

* **Ký tự ngắt dòng**: Bắt buộc là `\N` (chữ N in hoa). Ký tự `\n` in thường sẽ bị một số renderer hiển thị thành lỗi ký tự lạ.
* **Thẻ in nghiêng**: Dùng `{\i1}Nội dung{\i0}` cho suy nghĩ nội tâm hoặc tên riêng tác phẩm/chiêu thức.
* **Toàn vẹn dòng**: Số câu thoại dịch phải chuẩn xác 100% khớp với timeline ban đầu. Không gộp dòng, không tách dòng làm lệch phụ đề.

---

## 4. QUY TẮC GHI CÔNG & CREDITS FANSUB (CREDITS LOCALIZATION)

Khi gặp các dòng Credit ở cuối tập phim (các dòng có style `credits` hoặc nội dung về Translator, Timer, Editor, Quality Control, QC, Typesetter, Encoder,...):
* **Quy chuẩn ghi công**: Bắt buộc thay thế toàn bộ tên của nhóm sub ngoại quốc ban đầu bằng tên dịch giả tiếng Việt: **Amtia(NOFACE)**.
* **Mẫu chuyển ngữ chuẩn Fansub**:
  - `Translator: [Tên gốc]` ➔ `Phụ đề Việt ngữ (VietSub): Amtia(NOFACE)`
  - `Timer: [Tên gốc]` ➔ `Timing & Kỹ thuật: Amtia(NOFACE)`
  - `Editor: [Tên gốc]` ➔ `Dịch thuật & Biên tập: Amtia(NOFACE)`
  - `Quality Control / QC: [Tên gốc]` ➔ `Kiểm định chất lượng (QC): Amtia(NOFACE)`
  - `Final QC / Release: [Tên gốc]` ➔ `Phát hành bởi: Amtia(NOFACE)`

---

## 5. NGUYÊN TẮC CHỐNG LỖI FONT TIẾNG VIỆT & Ô VUÔNG TOFU (ANTI-TOFU FONT RULES)

1. **Tuyệt đối không giữ nguyên Font tiếng Anh từ file gốc**:
   * Các release group rip anime từ Crunchyroll/Erai-raws thường đính kèm file font rút gọn (subset) chỉ 1KB - 2KB (như `trebuc_0.ttf`, `arialbd_3.ttf`, `times_1.ttf`).
   * Các font này bị cắt sạch các ký tự mở rộng của tiếng Việt (Latin Extended Additional: `ẩ, ẫ, ợ, ứ, ế, ặ, ...`). Khi player nạp font đính kèm này, chữ sẽ bị biến thành ô vuông rỗng `□` (Ví dụ: *"run rẩy"* ➔ *"run r□y"*).
2. **Ép chuẩn sang Font tiếng Việt tiêu chuẩn (Segoe UI / Arial)**:
   * **`Segoe UI`**: Font chuẩn mặc định của Windows, thiết kế hiện đại, nét thanh mảnh rõ nét, 100% hỗ trợ đầy đủ tiếng Việt có dấu, và không bao giờ bị đụng độ với font attachment rác trong MKV.
   * **Encoding**: Bắt buộc ép `Encoding: 1` (Unicode) trong toàn bộ Style ASS.
3. **Chuẩn hóa Unicode NFC (Precomposed Normalization)**:
   * Toàn bộ văn bản dịch phải được chuẩn hóa qua `String.normalize('NFC')` để các ký tự có dấu thanh là 1 ký tự dựng sẵn duy nhất, không dùng dạng tổ hợp NFD làm vỡ font.
4. **Lưu file với UTF-8 with BOM (`\uFEFF`)**:
   * Đảm bảo mọi renderer trên Windows (MPC-HC, VSFilter, DirectVobSub, VLC) nhận diện chính xác UTF-8 ngay khi mở phim.

---

## 6. NGUYÊN TẮC TỰ ĐỘNG HÓA HOÀN TOÀN KHI DỊCH HÀNG LOẠT (FULL BATCH AUTOMATION)

1. **Thực thi một mạch không ngắt quãng**:
   * Khi người dùng ra lệnh *"dịch hết"*, *"dịch tất cả"* hoặc cung cấp thư mục chứa nhiều tập anime/phim: AI **bắt buộc tự động quét toàn bộ**, lập danh sách tất cả các tập chưa có phụ đề tiếng Việt.
   * Tiến hành xử lý tuần tự từng tập một: *Trích xuất/Nghe âm thanh ➔ Nghiên cứu Lore ➔ Lập ma trận xưng hô ➔ Dịch 2-pass ➔ Kiểm thử QA ➔ Xuất sub Segoe UI*.
2. **Tuyệt đối không dừng lại xin phép nửa chừng**:
   * Nghiêm cấm mọi hành vi dịch được 1 tập rồi dừng lại hỏi: *"Bạn có muốn dịch tiếp tập X không?"*.
   * Toàn bộ quy trình phải được thực thi tự động 100% (Full Automation). Chỉ gửi báo cáo tổng kết sau khi TẤT CẢ các tập phim đã được dịch xong xuôi và kiểm thử đạt chuẩn.

---

## 7. NGUYÊN TẮC ƯU TIÊN PHỤ ĐỀ TIẾNG Ả RẬP & BẢO TOÀN HIỆU ỨNG ASS (ARABIC-FIRST FX RULES)

1. **Ưu tiên dịch từ phụ đề tiếng Ả Rập trước tiên**:
   * Khi một tập phim có nhiều file phụ đề hoặc nhiều track phụ đề (Multi-Sub MKV), **BẮT BUỘC kiểm tra và ưu tiên chọn phụ đề tiếng Ả Rập (`ara` / `ar`, đặc biệt là định dạng `.ass` của các nhóm Fansub Ả Rập như *KiyoshiiSubs*) trước tiên**, sau đó mới đến tiếng Anh `.ass`, tiếng Anh `.srt` và các nguồn khác.
   * Mục đích: Tận dụng trọn vẹn hệ thống hiệu ứng Typesetting/Aegisub FX công phu (vòng ma pháp vector, chiêu thức phát sáng, karaoke OP/ED, tiêu đề tập) mà các bản rip tiếng Anh thông thường không có.
2. **Bảo toàn 100% FX & Chuyển đổi chuẩn RTL (Ả Rập) -> LTR (Tiếng Việt)**:
   * Giữ nguyên 1:1 toàn bộ số dòng ASS, không xóa các dòng vẽ vector (`\p1`–`\p4`) và karaoke Romaji/JP.
   * Dịch trọn vẹn mọi lớp chữ Ả Rập (thoại chính, dẫn chuyện, OP/ED, tiêu đề tập, Credits đổi sang **Amtia(NOFACE)** và mọi chiêu thức `SPELL`); xác minh sau dịch còn **0 ký tự Ả Rập (`[\u0600-\u06FF]`)**.
   * Với các chiêu thức tách nhiều từ cùng thời điểm (Ả Rập bố trí phải-sang-trái), bắt buộc sắp xếp lại thứ tự và căn lại tọa độ X (`\pos`/`\move`) sang chiều đọc trái-sang-phải của tiếng Việt để không bị ngược hay chồng chữ.
   * Xóa sạch ký tự điều khiển BiDi (`\u200e`, `\u200f`, `\u202a`–`\u202e`, `\u2066`–`\u2069`), đổi `Encoding: 178` -> `Encoding: 1`, thay toàn bộ font Ả Rập (cả ở Style lẫn thẻ inline `\fn...`) sang **`Segoe UI`**, cân lại kích cỡ chữ hợp lý cho 1080p và lọc bỏ dòng vector/karaoke rời khi xuất file `.vie.srt`.

---

## 8. QUY TẮC XỬ LÝ VIDEO CÓ HARDSUB (CẤM BÔI ĐEN — DỜI SUB VIỆT LÊN TRÊN)

1. **TUYỆT ĐỐI CẤM VẼ MẢNG ĐEN CHE HARDSUB (ZERO BLACK MASK BARS)**:
   * Không được dùng thanh/hộp màu đen (`\p1` mask bar hoặc `BorderStyle: 3` nền đục khổ lớn) để bôi đen che hardsub gốc (Trung/Anh/Nhật) vì làm mất phần lớn hình ảnh phía dưới và gây khó chịu khi xem.
2. **DỜI PHỤ ĐỀ VIỆT LÊN NGAY PHÍA TRÊN HARDSUB**:
   * Đo vùng hiển thị thực tế của hardsub gốc trên video (`1920x1080` thường nằm khoảng `y ≈ 975–1060`).
   * Nâng phụ đề tiếng Việt lên phía trên bằng `MarginV` phù hợp (ví dụ `Alignment: 2`, `MarginV: 120–135` trên `1920x1080` cho đáy chữ Việt tại `y ≈ 945–960`), đảm bảo có khoảng trống rõ ràng (`15–30px`) phía trên dòng hardsub gốc để tuyệt đối không chồng chữ.
   * Giữ kiểu hiển thị trong suốt chuẩn Fansub (`BorderStyle: 1`, `Segoe UI` đậm, `Outline: 3.5–4`, `Shadow: 1.5`) — không vẽ hộp đen che khung hình.
   * Luôn kiểm định bằng ảnh chụp Visual QA tại cảnh có hardsub dài/ngắn để chắc chắn bố cục sạch đẹp, không chạm hardsub và không đè lên mặt nhân vật.





