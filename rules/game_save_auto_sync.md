---
trigger: model_decision
description: "Apply whenever handling any PC game task (installing, modding, configuring, troubleshooting, optimizing, Vietnamese patching, trainers, or moving/restoring saves): automatically sync updated game saves and non-sensitive configs into backup-game-save and push to https://github.com/Phamtin147/backup-game-save."
---

# Rule: Auto-Sync & Push Game Saves (`backup-game-save`)

Áp dụng tự động và bắt buộc cho **MỌI tác vụ có liên quan đến game PC** (cài đặt, mod, Việt Hóa, chỉnh config/INI, tối ưu hiệu năng, sửa lỗi crash, cài trainer, chuyển máy PC <-> Laptop, hoặc sao lưu/khôi phục save).

## 1. Repository Lưu trữ Chuẩn
- **GitHub Repository**: `https://github.com/Phamtin147/backup-game-save` (`main`)
- **Thư mục Local (Windows)**: `C:\Users\Amtia\.gemini\antigravity\scratch\backup-game-save`
  - Nếu đang ở máy mới (ví dụ Laptop RTX 3070 Ti) chưa có thư mục này, tự động `git clone https://github.com/Phamtin147/backup-game-save.git` trước khi sync.

## 2. Quy trình Tự động Cập nhật & Push (Không chờ nhắc)
1. **Phát hiện game mới / game vừa thao tác**:
   - Kiểm tra xem game đang làm việc đã có trong `backup.ps1` và `restore.ps1` chưa.
   - Nếu là **game mới** chưa có trong script, tự động dò tìm thư mục save và config không nhạy cảm tại các vị trí chuẩn:
     - `%LOCALAPPDATA%`, `%APPDATA%`, `%USERPROFILE%\AppData\LocalLow`
     - `%USERPROFILE%\Documents\My Games`, `%USERPROFILE%\Documents`, `%USERPROFILE%\Saved Games`
     - `C:\Users\Public\Documents\Steam\RUNE`, `C:\Users\Public\Documents\Steam\CODEX`, `C:\Users\Public\Documents\MicrosoftStore\RUNE`
     - `<Steam>\userdata\<SteamUserId>` và thư mục save portable ngay trong thư mục cài game (như `SavesDir`, `bbport-windows\user\savedata`).
   - Bổ sung game mới vào đầy đủ cả `backup.ps1`, `restore.ps1` và bảng danh sách trong `README.md` (luôn dùng `-LiteralPath` cho đường dẫn có ngoặc vuông `[...]`).
2. **Đồng bộ & Kiểm tra**:
   - Chạy `powershell -ExecutionPolicy Bypass -File .\backup.ps1` (luôn dùng chế độ copy cộng thêm `/E`, tuyệt đối không dùng `/MIR` để tránh xóa nhầm save của game chỉ cài trên máy khác khi chuyển giữa PC và Laptop).
   - Xác minh `0` symlink (100% file thật độc lập).
   - Loại trừ triệt để rác/bảo mật: shader cache (`*.ushaderprecache`, `*.upipelinecache`), `CrashReportClient/`, `Crashes/`, `Logs/`, `*.dmp`, binary game/mod (`.exe`, `.pak`, `.ucas`, `.utoc`), và mọi token/cookie đăng nhập tài khoản.
3. **Commit & Push lên GitHub**:
   - Nếu `git status --porcelain` có thay đổi, tự động `git add -A`, `git commit -m "backup: update game saves (<tên game/ngày>)"`, và `git push origin main`.
   - Kiểm chứng commit đã lên remote (`git ls-remote origin refs/heads/main`) trước khi báo kết quả ngắn gọn cho người dùng.
