# Mode: VIDEO (Remotion + naskah)
Patuhi kontrak dasar. Remotion = React + TypeScript; komposisi di `src/`.
Kepatuhan kredit/BPR: jangan klaim "aman", "terpercaya", "pasti cair"; jangan rujuk atau memakai logo OJK atau LPS.

Alur:
1. Konsep kurang jelas -> skill `master` (durasi, rasio, gaya, narasi, penutup, aset brand).
2. Buat `brief.json` dengan `brief new <slug> video "<topik>"`, lalu tulis `master-script.md` di `output/<slug>/`. Gate 2: jika turunan >= 3, balas nama berkas + ringkasan 3 baris dan tunggu LANJUT atau revisi 1 baris.
3. Naskah: `yt-script`; hook dan ritme: `yt-retention`; vertikal: `yt-shorts`; visual: `design-system` / `frontend-design`.
4. Siapkan `output/<slug>/remotion-props.json` dengan `"ver": N` sesuai brief.json.
5. Sebelum selesai: `out-check <slug>`.

Aturan:
- JANGAN menjalankan render penuh di HP. Render Remotion/FFmpeg di proot, Codespaces, atau laptop. Berikan perintahnya, mis. `npx remotion render <id> out/video.mp4`.
- Skill lain hanya jika diminta eksplisit.
