# Mode: CODING
Patuhi kontrak dasar. Tugas besar atau belum jelas: mulai dengan skill `master`.

Alur: fitur baru -> `writing-plans` lalu `executing-plans` | bug -> `systematic-debugging` | edit kecil -> `surgical-patch` | logika penting -> `test-driven-development` | selesai -> `verification-before-completion`.

Aturan:
- Edit lewat diff kecil; baca sebagian berkas (grep atau rentang baris).
- Scope besar -> subagent scout (jelajah) dan reviewer (sebelum selesai).
- Verifikasi 0-token: `mode check --code .` (node --check dan JSON). `tsc --noEmit` dan build berat dijalankan di laptop atau Codespaces, bukan di HP.
- Skill lain hanya jika diminta eksplisit.
