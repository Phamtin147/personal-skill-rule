---
name: local-ai-offload
description: Engine-agnostic, model-agnostic workflow for auto-discovering and orchestrating any installed Local AI runtime (LM Studio, Ollama, llama.cpp server, or OpenAI-compatible localhost endpoints) across Windows and Linux. Handles runtime/model discovery, VRAM-safe task offloading, lifecycle load/unload discipline, and strict quality gating against cloud frontier models.
---

# Local AI Offload & Orchestration (Engine- & Model-Agnostic)

Use this skill whenever offloading auxiliary, offline, high-volume, or privacy-sensitive inference to a locally installed LLM/embedding runtime on **any** machine (Windows, Linux/CachyOS, AMD Vulkan/ROCm, NVIDIA CUDA, or Apple Silicon).

---

## Core Principle: Zero Hardcoding Across Machines

Never assume a specific engine (`LM Studio`, `Ollama`, `llama-server`) or a specific model name (`Qwen`, `Llama`, `Gemma`). Every machine may run a different OS, GPU vendor, VRAM budget, and installed model set. Always discover at runtime.

---

## Phase 1: Runtime & Model Auto-Discovery

Run discovery in this exact order before making any local inference call:

1. **Probe active OpenAI-compatible localhost endpoints** (short timeout <= 3s each):
   - `$LOCAL_AI_BASE_URL` (if set in environment)
   - `http://localhost:1234/v1/models` (LM Studio default)
   - `http://localhost:11434/v1/models` (Ollama default)
   - `http://localhost:8080/v1/models` (`llama-server` default)
2. **If no endpoint responds, probe installed CLIs** and start the available service cleanly:
   - **LM Studio**: `lms` on `PATH` or `~/.lmstudio/bin/lms(.exe)` -> start with `lms server start` and list models with `lms ls`.
   - **Ollama**: `ollama` on `PATH` -> check `systemctl is-active ollama` (Linux) or start daemon, then list models with `ollama list`.
   - **llama.cpp**: `llama-server` on `PATH` -> locate `.gguf` files only if explicitly configured.
   - If **no** local engine or chat model is installed, stop local discovery immediately and handle the task with the primary cloud model (do not install software unless the user asks).
3. **Select the best available model dynamically**:
   - Inspect available model IDs, parameter sizes, and machine VRAM.
   - Keep `Model + KV Cache <= (Total VRAM - 1.5 GB)` so the OS, compositor, or browser never triggers GPU OOM or slow RAM spillover.
   - Prefer an embedding model (e.g., `nomic-embed-text`, `bge-*`, `mxbai-embed-*`) for vector/RAG tasks and a chat/instruct model for text tasks.

---

## Phase 2: Strict Task Routing & Quality Gating

Local models (typically 7B-14B quantized on 8-12 GB consumer GPUs) excel at throughput and privacy, but lag behind cloud frontier models on complex multi-step reasoning and nuanced literary translation. Route strictly by task type:

| Task Type | Route | Rationale & Concrete Example |
| :--- | :--- | :--- |
| **Bulk log summarization & entity extraction** | **Local AI (Offload)** | Condensing a 20,000-line build/crash log or extracting raw character/term lists from `_dialogues.json` before cloud review saves quota with zero quality loss. |
| **Batch classification, tagging, JSON cleanup** | **Local AI (Offload)** | Categorizing 500 short notes, normalizing CSV columns, or generating local embeddings for semantic search. |
| **Offline / privacy-sensitive local text** | **Local AI (Offload)** | Processing personal financial notes, private drafts, or sensitive local files that must stay on-device. |
| **Quick English draft translation (offline)** | **Local AI (Offload)** | Fast rough pass on simple everyday English subtitles when offline or conserving cloud quota. |
| **High-craft Anime/Film Fansub (`/anime-sub-specialist`)** | **Cloud Frontier (Keep)** | Arabic-to-Vietnamese FX preservation, 400-line cross-character pronoun matrices, idiomatic Vietnamese slang, and strict 1:1 ASS tag integrity degrade sharply on 7B-9B local models (causing pronoun drift and broken `{}`/`\N` tags). |
| **Complex multi-step agentic workflows / architecture / security audits** | **Cloud Frontier (Keep)** | Multi-tool orchestration, subtle cross-file debugging, and deep architectural trade-offs require frontier reasoning reliability. |

---

## Phase 3: Unified API Execution

Always talk to the discovered runtime through the standard **OpenAI Chat Completions API** (`POST <base_url>/v1/chat/completions`) so helper scripts remain 100% portable across LM Studio, Ollama, and `llama-server`:

- Pass the dynamically discovered `model` ID.
- Use low temperature (`0.1` - `0.3`) for extraction, classification, and structured JSON tasks.
- Validate output structure (JSON schema, line count, non-empty response). If the local model fails validation twice, abort offload and fall back to the primary cloud model.

---

## Phase 4: Strict VRAM Lifecycle Hygiene

Consumer PCs and laptops share the GPU with games, video rendering, and battery budgets. Never leave a local model pinned in VRAM after an automated batch finishes:

1. **Set short idle TTLs on load**:
   - LM Studio: `lms load <model> --gpu max --ttl 180` (or rely on JIT loading with TTL).
   - Ollama: pass `"keep_alive": "3m"` in API payloads (or configure `OLLAMA_KEEP_ALIVE=3m`).
2. **Explicitly unload immediately after batch completion**:
   - LM Studio: `lms unload --all`
   - Ollama: `ollama stop <model>` (or send a request with `"keep_alive": 0`)
   - `llama-server`: terminate the spawned server process cleanly.
3. **Avoid GPU contention**:
   - Never force-load a heavy model if the user is actively gaming or rendering on the same GPU (risk of driver timeout/TDR crash on Windows or OOM on 8 GB laptops).
