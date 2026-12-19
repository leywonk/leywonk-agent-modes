# opencode-brain

Pusat otak, master rule, skill, dan command lintas perangkat (HP Termux/Debian, Laptop MX Linux, dan GitHub Codespaces).

## 1. Alur Kerja Harian (4 Perintah Utama)
- `opencode [proyek]` : masuk `app/` atau `app/<proyek>`, tarik pembaruan `opencode-brain`, lalu buka OpenCode.
- `update-github` / `/update-github` : abaikan file media/build besar, lalu `git add`, `git commit`, dan `git push` (otomatis `git init` + buat repo privat jika proyek baru).
- `bikin-video` / `/bikin-video` : nyalakan Codespaces, tarik kode & `opencode-brain` terbaru, lalu jalankan proses/render berat di cloud.
- `ambil-video` / `/ambil-video` : unduh hasil render ke folder lokal lalu otomatis matikan Codespaces agar kuota hemat.

## 2. Aturan Utama (Master Rule)
- **Cek Silang & Opsi Skill Luwes:** cek silang dulu skill yang terinstal, lalu tawarkan opsi kombinasi skill sesuai kompleksitas tanpa membatasi jumlah skill secara kaku.
- **Kolaborasi Lintas-Skill:** gabungkan skill berurutan/paralel dengan terus terang ringkas.
- **Luwes & Cepat:** langsung eksekusi bila jelas atau ada GAS; tanya maksimal 3 opsi dalam 1 putaran bila perlu.
- **Pagar Edit & Kepatuhan:** `src/Root.tsx` boleh fleksibel sesuai kebutuhan konten (cukup diubah saat tambah/ubah komposisi atau metadata, bukan saat revisi adegan/teks/audio), dan jangan sentuh episode di luar target, jangan push token/kredensial/media besar, dan hindari klaim terlarang atau menyebut lembaga pengawas keuangan terkait.

## 3. Daftar Command (`commands/`)
- **`/ambil-video`** — Pantau & unduh hasil render video dari GitHub Actions (atau Codespaces) ke folder proyek lokal
- **`/anti-slop`** — Comprehensive toolkit for detecting and eliminating "AI slop" - generic, low-quality AI-generated patterns in natural language, code, and design. Use when reviewing or improving content quality, preventing generic AI patterns, cleaning up existing content, or enforcing quality standards in writing, code, or design work.
- **`/avoid-ai-design`** — Audit and rewrite frontend UI to remove generic AI design patterns ("AI slop"), both the first-order defaults (purple gradients, Inter, a centered hero over three cards, untouched shadcn) and the second-order "tasteful AI" ones (cream with terracotta, near-black with acid green, all-caps mono chrome, one accented headline word, decorative 01/02/03). Use when asked to "de-slop a UI", "make a design look less AI-generated", "audit a page or component for AI design tells", "fix Claude/Codex-generated frontend that looks generic", or keep a multi-page site on one design system. Covers HTML/CSS and React/Tailwind/shadcn. Has a detection-only mode and a zero-dependency scanner (scripts/detect.mjs) for the code-certain tells.
- **`/banner-design`** — "Design banners for social media, ads, website heroes, creative assets, and print. Multiple art direction options with optional generated or supplied visuals. Actions: design, create, generate banner. Platforms: Facebook, Twitter/X, LinkedIn, YouTube, Instagram, Google Display, website hero, print. Styles: minimalist, gradient, bold typography, photo-based, illustrated, geometric, retro, glassmorphism, 3D, neon, duotone, editorial, collage."
- **`/bikin-video`** — Trigger & jalankan proses render video berat lewat GitHub Actions atau Codespaces
- **`/brainstorming`** — "You MUST use this before any creative work - creating features, building components, adding functionality, modifying behavior, or planning anything new, in software or out of it (a talk, a business, a renovation)."
- **`/brand`** — Brand voice, visual identity, messaging frameworks, asset management, brand consistency. Activate for branded content, tone of voice, marketing assets, brand compliance, style guides.
- **`/cavecrew`** — >
- **`/caveman-commit`** — >
- **`/caveman-compress`** — >
- **`/caveman-discover`** — >
- **`/caveman-evidence-review`** — >
- **`/caveman-explore`** — Read-only repository explorer for cold-start orientation, broad cross-file localization, or when a direct search failed. Skip it when the exact file or symbol is already named. Returns path:line citations only; its reads stay out of main context.
- **`/caveman-help`** — >
- **`/caveman-learn`** — Act on a Caveman learn report - review the ranked token sinks, apply cost-lowering fixes with per-edit consent, and report what those fixes returned. Use when asked to lower an agent's token cost, what caveman has saved, to trim a heavy CLAUDE.md, or to offload re-pasted context into cavemem.
- **`/caveman-manage`** — >
- **`/caveman-optimize`** — >
- **`/caveman-review`** — >
- **`/caveman-setup`** — >
- **`/caveman-stats`** — >
- **`/caveman`** — >
- **`/design-system`** — Token architecture, component specifications, and slide generation. Three-layer tokens (primitive→semantic→component), CSS variables, spacing/typography scales, component specs, strategic slide creation. Use for design tokens, systematic design, brand-compliant presentations.
- **`/design`** — "Comprehensive design skill: brand identity, design tokens, UI styling, logo generation (55 styles, Gemini, Atlas Cloud, MuAPI, or UberLLM AI), corporate identity program (50 deliverables, CIP mockups), HTML presentations (Chart.js), banner design (22 styles, social/ads/web/print), icon design (15 styles, SVG, Gemini 3.1 Pro), social photos (HTML→screenshot, multi-platform). Actions: design logo, create CIP, generate mockups, build slides, design banner, generate icon, create social photos, social media images, brand identity, design system. Platforms: Facebook, Twitter, LinkedIn, YouTube, Instagram, Pinterest, TikTok, Threads, Google Ads."
- **`/diagnosing-superpowers`** — Use when a superpowers session went wrong and your human partner wants to know why — repeated work, ignored plans, stumbles, poor results, a skill that didn't fire, "it took too long", "why is it so expensive", "what is it doing" — or wants to build a bug report for the superpowers maintainers, for the current session or a past one identified by id or path, on any harness.
- **`/discover-agentic`** — Automatically discover agentic workflow skills when building AI agents, implementing tool use patterns, managing context windows, decomposing complex tasks, or designing multi-step autonomous workflows. Activates for agentic AI development.
- **`/discover-api`** — Automatically discover API design skills when working with REST APIs, GraphQL schemas, API authentication, OAuth, JWT, rate limiting, API versioning, error handling, or endpoint design. Activates for backend API development tasks.
- **`/discover-cicd`** — Automatically discover CI/CD and automation skills when working with GitHub Actions, Jenkins, GitLab CI, pipelines, continuous integration, continuous deployment, or automated testing. Activates for CI/CD development tasks.
- **`/discover-cryptography`** — Automatically discover cryptography skills when working with encryption, TLS, certificates, PKI, and security
- **`/discover-data`** — Automatically discover data pipeline and ETL skills when working with ETL, data pipelines, streaming, batch processing, data validation, or pipeline orchestration. Activates for data development tasks.
- **`/discover-database`** — Automatically discover database skills when working with SQL, PostgreSQL, MongoDB, Redis, database schema design, query optimization, migrations, connection pooling, ORMs, or database selection. Activates for database design, optimization, and implementation tasks.
- **`/discover-debugging`** — Automatically discover debugging and profiling skills when working with GDB, LLDB, breakpoints, profiling, stack traces, memory leaks, core dumps, or performance profiling. Activates for debugging development tasks.
- **`/discover-distributed`** — Automatically discover distributed systems and realtime communication skills when working with consensus, CRDTs, replication, WebSocket, SSE, pub/sub, or event-driven architectures
- **`/discover-engineering`** — Automatically discover software engineering practice skills when working with code review, documentation, pair programming, production debugging, performance profiling, deployment strategies, or software engineering practices. Activates for engineering development tasks.
- **`/discover-frontend`** — Automatically discover frontend development skills when working with React, Next.js, UI components, state management, data fetching, forms, accessibility, performance optimization, or SEO. Activates for frontend web development tasks.
- **`/discover-infra`** — Automatically discover cloud, infrastructure, deployment, and container skills when working with AWS, GCP, Azure, Docker, Kubernetes, Terraform, Netlify, Heroku, serverless, or IaC
- **`/discover-math`** — Automatically discover mathematics and algorithm skills when working with linear algebra, calculus, optimization, statistics, probability, numerical methods, category theory, or topology. Activates for math development tasks.
- **`/discover-mcp`** — Automatically discover MCP (Model Context Protocol) skills when building MCP servers, designing tools, implementing resources/prompts, or testing MCP integrations. Activates for MCP server development tasks.
- **`/discover-ml`** — Automatically discover machine learning and AI skills when working with machine learning, PyTorch, training, inference, RAG, embeddings, fine-tuning, LLM, DSPy, HuggingFace, or diffusion models. Activates for ML development tasks.
- **`/discover-mobile`** — Automatically discover mobile development skills when working with iOS, Android, Swift, SwiftUI, React Native, mobile development, SwiftData, or app development. Activates for mobile development tasks.
- **`/discover-networking`** — Automatically discover networking and connectivity skills when working with TCP, UDP, DNS, mTLS, NAT traversal, SSH, Mosh, Tailscale, or network resilience. Activates for networking development tasks.
- **`/discover-product`** — Automatically discover product management skills when working with product management, roadmap, user stories, prioritization, metrics, or product strategy. Activates for product development tasks.
- **`/discover-research`** — Automatically discover research methodology skills when working with research methodology, literature review, systematic review, evidence synthesis, academic research, or experimental design. Activates for research tasks.
- **`/discover-security`** — Automatically discover security skills when working with authentication, authorization, input validation, security headers, vulnerability assessment, or secrets management. Activates for application security, OWASP, and security hardening tasks.
- **`/discover-systems-theory`** — Automatically discover eBPF, compiler, programming language theory, information retrieval, and formal verification skills when working with kernel tracing, parsers, type systems, Z3, Lean, or theorem proving
- **`/discover-testing`** — Automatically discover testing skills when working with unit testing, integration testing, e2e testing, TDD, test coverage, mocking, pytest, Jest, or test automation. Activates for testing development tasks.
- **`/discover-wasm`** — Automatically discover WebAssembly skills when working with WebAssembly, WASM, WASI, wasm-bindgen, Rust to WASM, wasm-pack, or browser runtime. Activates for WASM development tasks.
- **`/discover-zig`** — Automatically discover Zig programming skills when working with Zig, comptime, allocators, build.zig, safety, C interop, memory management, or systems programming. Activates for Zig development tasks.
- **`/dispatching-parallel-agents`** — Use when facing 2+ independent tasks that can be worked on without shared state or sequential dependencies
- **`/elegant-design`** — Create world-class, accessible, responsive interfaces with sophisticated interactive elements including chat, terminals, code display, and streaming content. Use when building user interfaces that need professional polish and developer-focused features.
- **`/executing-plans`** — Use when executing an implementation plan in the current session as the implementer yourself — your human partner chose inline execution, or no subagent tool is available
- **`/finishing-a-development-branch`** — Use when implementation is complete, all tests pass, and you need to decide how to integrate the work
- **`/frontend-design`** — Guidance for distinctive, intentional visual design when building new UI or reshaping an existing one. Helps with aesthetic direction, typography, and making choices that don't read as templated defaults.
- **`/grill-me`** — A relentless interview to sharpen a plan or design.
- **`/grill-with-docs`** — A relentless interview to sharpen a plan or design, which also creates docs (ADR's and glossary) as we go.
- **`/grilling`** — Grill the user relentlessly about a plan, decision, or idea. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases.
- **`/ig-audit`** — >-
- **`/ig-caption`** — >-
- **`/ig-carousel`** — >-
- **`/ig-comment`** — >-
- **`/ig-dm`** — >-
- **`/ig-human`** — >-
- **`/ig-plan`** — >-
- **`/ig-profile`** — >-
- **`/ig-reel`** — >-
- **`/ig-reply`** — >-
- **`/ig-repurpose`** — >-
- **`/ig-story`** — >-
- **`/ig-viral`** — >-
- **`/investigate-first`** — Diagnose ambiguous failures before editing. Use for unknown causes, intermittent behavior, performance regressions, or investigations needing evidence-ranked hypotheses.
- **`/lean-build`** — Build feature work with high overbuilding risk. Use for new behavior, product slices, or integrations where repository reuse, strict scope, and an explicit stop condition matter.
- **`/lean`** — Security guidance and vulnerability review for codebases, APIs, services, CLI tools, libraries, and daemons. Use for security questions, focused reviews, vulnerability research, security audits, pen tests, or the security review of one change (a diff, branch, merge request, or pull request, in a session or in CI). Run the complete workflow only for explicit codebase audit or pen-test requests, full/comprehensive/end-to-end reviews, or requested report artifacts.
- **`/megacave`** — >
- **`/migration`** — Implement reversible compatibility-safe transitions. Use for schema, data, API, protocol, configuration, or dependency migrations requiring rollback and preservation proof.
- **`/ponytail-audit`** — >
- **`/ponytail-debt`** — >
- **`/ponytail-gain`** — >
- **`/ponytail-help`** — >
- **`/ponytail-review`** — >
- **`/ponytail`** — >
- **`/rancang-app`** — Universal Principal Product Architect — Analisa blind spot, celah manipulasi & edge case sebelum membuat aplikasi
- **`/receiving-code-review`** — Use when receiving code review feedback, before implementing suggestions, especially if feedback seems unclear or technically questionable - requires technical rigor and verification, not performative agreement or blind implementation
- **`/remotion-motion`** — Panduan desain animasi Remotion dinamis (anti-kaku, layout, spring, highlight, safe-zone 9:16) dan fleksibilitas src/Root.tsx
- **`/replica-architect`** — >-
- **`/replica-backend`** — >-
- **`/replica-brand`** — >-
- **`/replica-build`** — >-
- **`/replica-deploy`** — >-
- **`/replica-design`** — >-
- **`/replica-diff`** — >-
- **`/replica-entrepreneur`** — >-
- **`/replica-launch`** — >-
- **`/replica-recon`** — >-
- **`/replica-test`** — >-
- **`/requesting-code-review`** — Use when completing tasks, implementing major features, or before merging to verify work meets requirements
- **`/safe-refactor`** — Restructure code while preserving behavior. Use for extraction, consolidation, ownership moves, or cleanup where verification must bracket structural edits.
- **`/security-audit`** — Security guidance and vulnerability review for codebases, APIs, services, CLI tools, libraries, and daemons. Use for security questions, focused reviews, vulnerability research, security audits, pen tests, or the security review of one change (a diff, branch, merge request, or pull request, in a session or in CI). Run a full audit only for explicit codebase audit or pen-test requests, full/comprehensive/end-to-end reviews, or requested report artifacts.
- **`/slides`** — Create strategic HTML presentations with Chart.js, design tokens, responsive layouts, copywriting formulas, and contextual slide strategies.
- **`/subagent-driven-development`** — Use when executing implementation plans with independent tasks in the current session
- **`/surgical-patch`** — Fix bugs and small behavior changes at the narrowest responsible layer. Use when regression proof, preserved surrounding behavior, and task-relevant tests matter.
- **`/systematic-debugging`** — Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes
- **`/taste-skill`** — >-
- **`/test-driven-development`** — Use when implementing any feature or bugfix, before writing implementation code
- **`/typed-holes-refactor`** — Refactor codebases using Design by Typed Holes methodology - iterative, test-driven refactoring with formal hole resolution, constraint propagation, and continuous validation. Use when refactoring existing code, optimizing architecture, or consolidating technical debt through systematic hole-driven development.
- **`/ui-styling`** — Create beautiful, accessible user interfaces with shadcn/ui components (built on Radix UI + Tailwind), Tailwind CSS utility-first styling, and canvas-based visual designs. Use when building user interfaces, implementing design systems, creating responsive layouts, adding accessible components (dialogs, dropdowns, forms, tables), customizing themes and colors, implementing dark mode, generating visual designs and posters, or establishing consistent styling patterns across applications.
- **`/ui-ux-pro-max`** — "UI/UX design intelligence for web, mobile, and desktop. This skill should be used when designing, building, reviewing, or fixing interfaces, including pages, components, design systems, accessibility, interaction, responsive layout, typography, color, charts, and stack-specific UI implementation. Searchable local data: 80 searchable styles (51 active), 194 product palettes and reasoning profiles, 74 font pairings, 141 UX guidelines, 105 icons, 20 GSAP presets, 25 chart types, and 23 stacks."
- **`/ultracave`** — >
- **`/update-github`** — Commit & push perubahan proyek aktif ke GitHub (auto init & buat repo jika proyek baru)
- **`/using-git-worktrees`** — Use when starting feature work that needs isolation from current workspace or before executing implementation plans - ensures an isolated workspace exists via native tools or git worktree fallback
- **`/using-superpowers`** — Use when starting any conversation - establishes how to find and use skills, requiring skill invocation before ANY response including clarifying questions
- **`/verification-before-completion`** — Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming output before making any success claims; evidence before assertions always
- **`/verify-and-stop`** — Prove existing work meets acceptance conditions without expanding scope. Use for validation-only tasks, completion checks, focused gate runs, and last-mile proof.
- **`/writing-plans`** — Use when you have a spec or requirements for a multi-step task, before touching code
- **`/writing-skills`** — Use when creating new skills, editing existing skills, or verifying skills work before deployment
- **`/yt-audit`** — >-
- **`/yt-chapters`** — >-
- **`/yt-comment`** — >-
- **`/yt-edit`** — >-
- **`/yt-package`** — >-
- **`/yt-plan`** — >-
- **`/yt-retention`** — >-
- **`/yt-script`** — >-
- **`/yt-seo`** — >-
- **`/yt-shorts`** — >-
- **`/yt-viral`** — >-

## 4. Katalog Skill (`skills/`)
- **`arsitek-penghasilan-pasif`** — Arsitek strategi bisnis digital dan sistem penghasilan pasif/semi-pasif dengan analisis kelayakan berbasis data, matriks skor, perancangan produk digital, otomatisasi alur kerja, dan manajemen risiko portofolio.
- **`bikin-video`** — Router hemat token untuk diskusi singkat konsep video pendek vertikal (1080x1920) lalu membuatkan videos/<slug>/config.json dan Scene.tsx bergaya 2D film yang beranimasi 3 lapis, adaptif tema, dan memilih kolaborasi skill secara selektif untuk Remotion + edge-tts + GitHub Actions.
- **`ffmpeg-skill`** — Make the build step a real gate on what you actually distribute — build scripts that warn and exit 0 on a missing input, size checks with only an upper bound, hand-maintained file lists that drift from the entrypoints they must cover, committed bundles that go stale when only the source changes, GNU-only shell in release scripts that aborts on the other OS, and verification that runs against the source tree instead of the artifact. Use when writing or reviewing a build/package script, a `dist/` copy step, a release workflow that uploads a zip or installer, or a committed compiled asset.
- **`find-skills`** — Helps users discover and install agent skills when they ask questions like "how do I do X", "find a skill for X", "is there a skill that can...", or express interest in extending capabilities. This skill should be used when the user is looking for functionality that might exist as an installable skill.
- **`frontend-design`** — >
- **`leywonk-frontend-design`** — Standar desain visual motion graphics 9:16 berkarakter tinggi untuk Remotion.
- **`leywonk-real-sfx`** — Efek suara prosedural ala Earshot & penempatan SFX tepat di frame animasi ala Real SFX.
- **`leywonk-video-editing`** — Panduan render dan pasca-produksi FFmpeg untuk hasil akhir video vertikal 9:16.
- **`leywonk-voicestudio`** — Pembuatan sulih suara (Voice Over) Bahasa Indonesia otomatis menggunakan edge-tts dan sinkronisasi durasi frame Remotion.
- **`master-router`** — Master rule luwes berbasis cek silang skill terinstal, tanpa batas jumlah skill kaku, kolaborasi lintas-skill, dan kepatuhan proyek
- **`remotion-best-practices`** — Router for all Remotion skills
- **`remotion-captions`** — Transcribing, displaying and animating captions
- **`remotion-create`** — Create a new Remotion video
- **`remotion-docs`** — Search Remotion documentation
- **`remotion-elements`** — Installs Elements, reusable video components such as titles, backgrounds, charts and caption styles, into a Remotion project with `npx remotion elements use`. Registers Element libraries in Remotion Studio with `npx remotion elements add-library`. Use when given an Element page URL or an Element library URL, or when a video needs a ready-made component.
- **`remotion-interactivity`** — Structures Remotion markup so layers, timing and styles are editable in Remotion Studio. Use when writing a new composition or restructuring existing markup.
- **`remotion-license`** — Answer Remotion licensing questions, open checkout for a configured license, and manage project members and invitations.
- **`remotion-maps`** — Remotion Map animation knowledge
- **`remotion-markup`** — Content, animation and effects best practices
- **`remotion-motion`** — Panduan desain animasi Remotion dinamis (anti-kaku, layout, spring, highlight, safe-zone 9:16) dan fleksibilitas src/Root.tsx
- **`remotion-multimedia`** — Interacting with Mediabunny
- **`remotion-render`** — Export a Remotion video, still image, or editable OpenTimelineIO timeline
- **`remotion-saas`** — Build an app with Remotion
- **`remotion-studio`** — Preview a Remotion video
- **`remotion-upgrade`** — Upgrade Remotion, and related packages
- **`replica-architect`** — >-
- **`replica-backend`** — >-
- **`replica-brand`** — >-
- **`replica-build`** — >-
- **`replica-deploy`** — >-
- **`replica-design`** — >-
- **`replica-diff`** — >-
- **`replica-entrepreneur`** — >-
- **`replica-launch`** — >-
- **`replica-recon`** — >-
- **`replica-test`** — >-
- **`ui-ux-pro-max`** — "Design banners for social media, ads, website heroes, creative assets, and print. Multiple art direction options with optional generated or supplied visuals. Actions: design, create, generate banner. Platforms: Facebook, Twitter/X, LinkedIn, YouTube, Instagram, Google Display, website hero, print. Styles: minimalist, gradient, bold typography, photo-based, illustrated, geometric, retro, glassmorphism, 3D, neon, duotone, editorial, collage."
- **`youtube-faceless-studio`** — Studio produksi end-to-end untuk channel YouTube faceless (tanpa wajah), mencakup riset niche, identitas visual, skrip retensi tinggi (Shorts & Long-form), paket CTR judul-thumbnail, SEO komunitas, dan repurposing lintas platform.

## 5. Sinkronisasi
- Tarik: `~/opencode-brain/sync.sh pull`
- Perbarui & push: `~/opencode-brain/update-readme.sh && ~/opencode-brain/sync.sh push "update"`

## Daftar Perintah Penting & Shortcut GitHub

### 1. Shortcut GitHub & Sinkronisasi Laptop <-> HP
- `opencode-brain-push "pesan commit"`: commit dan push perubahan `opencode-brain` (`AGENTS.md`, `commands/`, `skills/`, `README.md`) dari laptop ke GitHub.
- `opencode-brain-update`: tarik update terbaru `opencode-brain` di HP (Termux / Debian) secara manual kapan saja.
- `/root/opencode-brain/sync.sh pull`: sinkronisasi manual repo di dalam lingkungan Debian HP.
- `git config --global --add safe.directory /sdcard/app/remotion`: izinkan operasi Git di folder penyimpanan `/sdcard/app/remotion` pada Termux/Android.
- `git status -s && git pull --rebase && git push`: cek perubahan bersih, tarik riwayat terbaru tanpa *merge* berantakan, lalu dorong commit ke GitHub.

### 2. Perintah Update `README.md`, Agent, Command & Skill
- Jalankan skrip generator `README.md` (`~/opencode-brain/update-readme.sh`) lalu tutup dengan `opencode-brain-push` agar dokumentasi di GitHub selalu sinkron dengan isi *brain*.
- Saat menambah atau memperbarui *agent*, aturan di `AGENTS.md`, *skill* (`skills/<nama>/SKILL.md`), atau *command* slash (`commands/<nama>.md` / `~/.config/opencode/commands/<nama>.md`), selalu sertakan pembaruan dokumentasi di `README.md`.

### 3. Cek Model & Konfigurasi OpenCode
- `google/gemini-3-flash-preview` (model utama) dan `google/gemini-3.1-flash-lite` (`small_model`) di `opencode.json` untuk alur kerja harian yang stabil.
- Tekan `Ctrl+P` di dalam OpenCode untuk mengganti model aktif bila ada model yang terkena limit atau *end of life*.
