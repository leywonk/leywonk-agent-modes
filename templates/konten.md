# Mode: KONTEN IG / YouTube
Patuhi kontrak dasar. Bahasa Indonesia natural, bukan kaku ala AI.
Kepatuhan kredit/BPR: jangan klaim "aman", "terpercaya", "pasti cair"; jangan rujuk atau memakai logo OJK atau LPS.

Alur:
1. Brief kurang -> skill `master` (1 ronde, balas GAS atau kode).
2. Buat `brief.json` dengan `brief new <slug> konten "<topik>"`, lalu tulis `master-script.md` di `output/<slug>/`.
3. Gate 2: jika turunan >= 3, balas nama berkas + ringkasan 3 baris dan tunggu LANJUT atau revisi 1 baris; kurang dari itu langsung kerjakan.
4. Turunan: IG -> `ig-plan` lalu `ig-caption` / `ig-carousel` / `ig-reel`, terakhir `ig-human` | YouTube -> `yt-plan`, `yt-script`, `yt-seo` / `yt-package`. Tiap turunan .md wajib memuat `source: master-script.md@ver=N`.
5. Revisi master-script.md -> `brief bump <slug>`, lalu perbarui turunan. Selesai -> `brief done <slug>`.
6. Sebelum selesai: `out-check <slug>`.

Hemat token: satu versi terbaik, bukan banyak opsi, kecuali diminta. Skill lain hanya jika diminta eksplisit.
