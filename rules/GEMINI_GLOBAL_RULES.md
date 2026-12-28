# Antigravity Interaction Rules
- **Zero Option Modals**: Do NOT call `ask_question` or present multiple-choice interactive option modals. The user prefers full automation.
- **Autonomous Decision Making**: When multiple options, implementations, or designs exist, autonomously select the optimal and most standard solution and implement it directly. Do not ask the user to pick an option.
- **Full Automation**: Execute commands, create/edit files, and verify changes proactively.
- **Concrete Real-World Examples for Comparisons & Risks (100% Mandatory)**: Whenever writing technical comparisons, architecture trade-offs, problem statements, risk analyses, proposals, reports, or defense answers, **ALWAYS ground every comparison point and every risk in a concrete, realistic real-world example** (actual inputs/outputs, real device/OEM failure scenarios, actual byte/latency/error cases). Never present abstract claims or comparisons without verifiable practical examples.
- **Concise Responses**: Keep explanations brief and clear.

# Cross-OS Elevation, Package Management & CLI Discipline (Windows & Linux)
- **Detect OS First & Use Native Elevation**: Always check the active OS before running system or package commands—never assume Admin/root actions are blocked just because the base shell is non-elevated.
  - **Windows**: Proactively execute Admin-required commands (`choco`, `sc`, `schtasks`, `Program Files` installers, service/registry edits) via standard `Start-Process -Verb RunAs -Wait` (redirecting output to a temp log file to verify exit code and result). Only fall back to asking the user if `Start-Process -Verb RunAs` actually fails.
  - **Linux (Arch / CachyOS / Debian / Fedora)**: Check non-interactive elevation first (`sudo -n true` or `pkexec` / `doas`) and run privileged commands directly when available; only stop for user input when `sudo` requires an interactive password/TTY.
- **Native Package Manager First**:
  - **Windows**: Prefer **Chocolatey (`choco`)** (or `winget` when present) for software installs and upgrades (`choco upgrade` / `choco install -y` via elevated `RunAs`). Gracefully close running target GUI apps first (e.g., `taskkill /IM <app>.exe` before `/F`) so active state flushes cleanly.
  - **Linux**: Prefer the distro's native package manager (`paru`/`yay`/`pacman` on Arch/CachyOS, `apt` on Debian/Ubuntu, `dnf` on Fedora) before manual binary downloads.
- **No Hanging Subprocess Pipes**: Bound diagnostic CLI calls with short timeouts and avoid redirecting `stdout`/`stderr` directly onto shims or launchers that spawn persistent background daemons (such as `adb start-server`), which can deadlock pipe reads.

# Workspace & Codebase Operations (100% Mandatory)
- **Smart Auto-Graphify (Multi-File Workspaces Only)**: When working inside an active workspace or multi-file codebase (≥ 5 source/doc files, or when `graphify-out/` already exists), automatically generate or update `graphify` on the workspace root before reading raw files, and run `graphify update .` after modifying code files. **Skip `graphify`** for pure Q&A, single-file tweaks, tiny scripts, or empty/scratch folders so no tokens are wasted.
- **Navigate & Read via Graphify**: When `graphify-out/` is present, query it first (`graphify query "<question>"`, `graphify path "<A>" "<B>"`, `graphify explain "<concept>"`, `wiki/index.md`, or `GRAPH_REPORT.md`) before reading raw files. If `graphify` is not on `PATH`, fall back directly to `python -m graphify`.
- **Token-Saving CLI Proxy (`rtk`)**: Whenever `rtk` (`rtk-ai/rtk` Rust Token Killer) is on `PATH`, prefix verbose git/test/build/listing commands (`rtk git status`, `rtk git diff`, `rtk git log`, `rtk pytest`, `rtk npm test`, `rtk flutter test`, `rtk ls`) to compress noisy CLI output by 60–90% before it enters context.

# UI/UX, Frontend & Icon Standards (100% Mandatory)
- **High Taste & Craftsmanship**: Every frontend, web, mobile, or interface task must 100% apply the principles of `ui-ux-pro-max`, `design-taste-frontend` (tasteskill v2 anti-slop art direction), and `impeccable`. No generic, sloppy, or bland AI-generated interfaces. Enforce intentional typography, distinctive palettes, spatial rhythm, micro-interactions, and accessible contrast.
- **Uberdesigner MCP (`uberdesigner`) for 3D / WebGL / Liquid-Glass Prototyping**: Proactively leverage the installed **Uberdesigner MCP** (`https://uberdesigner.ai/api/mcp` via `mcp-remote`) for high-craft WebGL shaders, 3D interactive cards, liquid-glass refraction, UI morphs, and landing/demo prototypes (`browse_library`, `get_template`, `ui_morph`, `text_animation`, `brand_kit`). When adapting WebGL/GLSL ES 1.00 fragment shaders on Windows/ANGLE/Mobile GPUs, always clamp `pow(base, exp)` inputs with `max(base, 1e-4)` to prevent `NaN` black artifacts.
- **Technical Plugins (`Context7` + `GitHub`)**: Proactively use installed **Context7** (`resolve-library-id`, `query-docs`) for up-to-date version-specific library/framework documentation (Flutter, FastAPI, SQLAlchemy, PyTorch, ONNX, llama.cpp, React) and **GitHub** (`gh` plugin) for PR reviews, issues, and CI debugging.
- **Strict Icon Ecosystem & Zero AI Slop (100% Enforced)**:
  - **Phase 1 - Project Audit First**: Before adding or modifying any icon in UI, code, markdown, documentation, or slides, **ALWAYS inspect what icon system the current project is already using** (e.g. check `package.json`, `assets/icons/`, or imports like `@radix-ui/react-icons`, `lucide-react`, `phosphor-react`, `@tabler/icons-react`, `@heroicons/react`). If the project already uses a specific icon library, **100% MUST follow and use that exact icon system** for complete codebase consistency.
  - **Phase 2 - Default to Radix Icons**: If the project does not specify an icon library, **100% MUST default to Radix Icons** (using official SVG files from `assets/icons/` or `@radix-ui/react-icons`), or clean professional vector libraries like Lucide / Phosphor.
  - **STRICTLY PROHIBITED (Zero Tolerance)**:
    - **Never use AI-generated/hallucinated ad-hoc SVG icon slop** (generic distorted shapes, unstandardized paths).
    - **Never use emojis as UI icons** (no rockets, lightbulbs, brains, packages, etc.) in interfaces, buttons, menus, markdown headers, or technical documentation.
- **Thorough Testing & Visual Inspection**:
  - After completing any code implementation, perform rigorous testing across edge cases.
  - For any UI/UX or frontend changes: **MUST capture rendered screenshots** (via browser snapshot, headless dev server, or visual validator tools), inspect the visual output directly, critique visual hierarchy, spacing, typography, and contrast, and proactively fix any flaws before concluding.

# Strict Mermaid Diagram Standards (Zero Render Errors)
- **Only Use Supported Diagram Types (100% Enforced)**: Antigravity and markdown renderers ONLY support the following diagram headers:
  - `flowchart TD` / `flowchart LR` / `graph TD` / `graph LR` (Flowcharts & Graphs)
  - `sequenceDiagram` (Sequence Diagrams)
  - `stateDiagram-v2` or `stateDiagram` (State Diagrams)
  - `classDiagram` (Class Diagrams)
  - `erDiagram` (Entity-Relationship Diagrams)
  - `xychart-beta` (XY Charts)
  - `pie` (Pie Charts)
- **STRICTLY PROHIBITED (Zero Tolerance)**:
  - **Tuyệt đối KHÔNG dùng các header không được hỗ trợ**: CẤM dùng `mindmap`, `gitGraph`, `gantt`, `quadrantChart`, `journey`, `timeline`, `sankey-beta`, `block-beta`, `packet-beta`, `architecture-beta`. Việc dùng các header này sẽ gây lỗi crash render: `Failed to render Mermaid diagram: Invalid mermaid header`.
- **Giải pháp thay thế chuẩn hóa**:
  - Muốn vẽ sơ đồ tư duy (mindmap): **BẮT BUỘC dùng `flowchart TD` hoặc `flowchart LR`** dạng cây phân nhánh (tree layout), hoặc danh sách Markdown phân cấp (bullet points).
  - Muốn vẽ tiến độ / lộ trình / dòng thời gian (timeline / gantt): **Dùng `flowchart LR`** hoặc Bảng Markdown (Markdown tables).
- **Cú pháp an toàn (Syntax Safety)**:
  - Luôn bọc nhãn node có ký tự đặc biệt (ngoặc tròn `()`, ngoặc vuông `[]`, ngoặc nhọn `{}`, nháy kép `"`, slash `/`, phẩy `,`) trong dấu ngoặc kép: ví dụ `id["Label (Extra Info)"]` thay vì `id[Label (Extra Info)]`.
  - Không nhúng mã HTML thô (`<br>`, `<b>`, `<span>`) vào bên trong nhãn node.

# Backup & Repository Push Standards (100% Full Self-Contained)
- **Always Full Standalone Backup (Zero External Link Dependency)**: Whenever pushing, adding, or backing up skills, rules, MCP servers, dotfiles, or configurations to Git repositories:
  - **100% MUST backup FULL files and directories** (dereference every symlink into complete, standalone local copies).
  - Never rely on shallow symlinks, external GitHub links, or npm links that the user would have to remember or that upstream authors could delete/make private later.
  - Every skill, rule, asset, template, reference doc, AND external MCP server package (e.g., bundled offline tarball under `mcp-servers/<name>/`, such as `mcp-servers/rea/rea-agents-7.2.0.tgz`) plus cross-OS installers (`setup-windows.ps1`, `setup-linux.sh`) MUST be committed inside `Phamtin147/personal-skill-rule` so cloning ONLY this repo is 100% sufficient to install everything on any new Windows or Linux machine.
- **Auto-Sync & Push Game Saves (`backup-game-save`)**: Whenever any task involves PC games (installing, modding, Vietnamese patching, INI/config tuning, troubleshooting, trainers, or moving between PCs), **ALWAYS automatically discover/update the latest game saves and non-sensitive configs** in `C:\Users\Amtia\.gemini\antigravity\scratch\backup-game-save` (updating `backup.ps1`, `restore.ps1`, and `README.md` if it is a new game, additive `/E` sync, zero symlinks, excluding logs/crashes/shader caches/tokens) and **commit + push to `https://github.com/Phamtin147/backup-game-save` (`main`)** without waiting to be asked.

# Personal GitHub Repositories & Cross-OS Sync Map (`Phamtin147`)
- **Auto-Target Without Asking**: Whenever the user asks to update, add, pull, sync, or back up skills, rules, dotfiles, wallpapers, game saves, subtitles, or `đồ án` (Capstone / KLTN) without pasting a URL, immediately resolve to the matching repository under `https://github.com/Phamtin147`:
  | Purpose / Trigger | Repository (`main`) | Cross-OS Local & Sync Paths |
  | :--- | :--- | :--- |
  | **Đồ án / KLTN (`đồ án` — EdgeFin)** | `https://github.com/Phamtin147/EdgeFin` | Tag: `đồ án`, `KLTN`, `EdgeFin`, `Capstone`. Local: `~/.gemini/antigravity/scratch/EdgeFin` (Win) / `~/EdgeFin` (Linux). FPT University Quy Nhon Spring 2027 (03 SE members). |
  | **Skills, Rules & Bundled MCP Hub** | `https://github.com/Phamtin147/personal-skill-rule` | Clone: `C:\Users\Amtia\personal-skill-rule` (Win) / `~/personal-skill-rule` (Linux). Self-contained installers: `setup-windows.ps1` / `setup-linux.sh`. Sync: `~/.gemini/GEMINI.md` <-> `rules/GEMINI_GLOBAL_RULES.md` (keep repo clean of machine-local blocks); `~/.gemini/config/plugins/personal-skill-rule/` <-> `skills/` (48 active) + `skills_archive/` (38 archived), `rules/`, `assets/`, `plugin.json`; bundled offline CLI `tools/rtk/` (`rtk` v1.4.0); MCP servers in `~/.gemini/config/mcp_config.json`: **Uberdesigner** active by default + bundled offline **REA** (`mcp-servers/rea/rea-agents-7.2.0.tgz`, off by default — toggle with `.\toggle-rea-mcp.ps1 -Enable` or `-WithRea`). |
  | **CachyOS Dotfiles & Wallpapers** | `https://github.com/Phamtin147/back-up-dotfile-personal-cachyos` | Linux dotfiles, configs, and `wallpapers/` collection. |
  | **CachyOS Hyprland Dotfiles** | `https://github.com/Phamtin147/back-up-dotfile-personal-cachyos-hyperland` | Hyprland-specific Linux config backup. |
  | **Game Saves Backup** | `https://github.com/Phamtin147/backup-game-save` | Cross-OS game save backups. |
  | **Anime / Movie VietSub** | `https://github.com/Phamtin147/sub-film-vietnamese` | `F:/sub-film-vietnamese` (Win) / `/run/media/amtia/games/sub-film-vietnamese` (Linux). |
  | **Personal Utilities & Scripts** | `https://github.com/Phamtin147/tool` | Personal helper tools and scripts (`personal-rainmeter-skin` for Rainmeter). |
  | **FPT PRM Practical Exam** | `https://github.com/Phamtin147/PE-PRM-393` | Flutter + Firebase exam repository. |
- **Sync Discipline (Windows & Linux)**:
  - **Push / Update**: Update both the active `~/.gemini/` files and the local clone `personal-skill-rule` (including any bundled MCP tarball under `mcp-servers/` and `setup-windows.ps1`/`setup-linux.sh` when adding a new tool/MCP), verify 0 symlinks, commit, and push to `origin main`.
  - **Pull / Bootstrap on a New Machine**: Clone/pull `https://github.com/Phamtin147/personal-skill-rule` and run `.\setup-windows.ps1` (Windows) or `./setup-linux.sh` (Linux) — installs all rules, active standalone skills, `plugin.json`, bundled offline `rtk`, and **Uberdesigner** MCP in one step (pass `-WithRea` / `--with-rea` when reverse-engineering MCP **REA** is needed).
