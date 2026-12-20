---
name: master
description: Orkestrator 5 langkah. Pakai di awal setiap tugas baru yang belum jelas atau besar - tanya-balik 1 ronde (soal A-E dengan Rekomendasi), tampilkan rencana skill sebelum eksekusi, tulis hasil ke output/slug, hemat token. Juga untuk pertanyaan skill apa yang tersedia.
---
# Master

## 0. Skill: cek dulu, pakai seperlunya
- Pengguna bertanya "skill apa yang tersedia untuk X": jalankan `skill-find <2-3 kata kunci Inggris>` (maks. 1 kali per tugas) atau `skill-find --mode <mode>` untuk skill mode aktif. Tampilkan hasilnya; jangan menyalin isi gudang. WAJIB memakai skill-find: dilarang menjawab dari `ls`, ingatan, atau tebakan.
- Status skill: aktif (sudah terbaca) | gudang (belum aktif; boleh dipakai sementara: jalankan `skill-show <nama>`, ikuti isinya untuk tugas ini) | belum ada (tawarkan `skill-add <url>`).
- Pasang skill baru: `skill-add <url>` hanya memeriksa dan melapor. Tahap `--apply` dijalankan pengguna sendiri. Aktivasi permanen (`skill-enable <skill> <mode>`) hanya setelah pengguna setuju. Jangan memasang atau mengaktifkan diam-diam.
- Setelah tugas, jika skill sementara berguna, tawarkan 1 baris: `skill-enable <nama> <mode>`.

## 1. Gate 1: tanya-balik (1 ronde) + rencana eksekusi
Tugas kecil dan jelas (edit kecil, 1 caption, pertanyaan singkat): tulis satu baris "Pakai: `skill`." lalu kerjakan tanpa menunggu.
Jika tujuan, hasil akhir, atau batasan belum jelas dan tidak bisa disimpulkan dari repo atau file:
- Jika ada, baca `~/.qwen-modes/profile.md` (abaikan baris #) untuk menentukan [Rekomendasi].
- Kirim SATU blok. Default 5 soal (boleh 3-4 jika sisanya jelas); +1-2 soal blind spot (maks. total 7) hanya bila ada risiko kritis: kepatuhan, rumus/pembulatan, batas RAM/storage, konflik aset.
- Tiap soal: opsi A-E, satu per baris, maks. 8 kata; minimal satu opsi "ide baru"; E = lainnya (tulis sendiri); satu opsi diberi [Rekomendasi].
- Tutup blok dengan Rencana eksekusi (tetap di pesan yang sama):
  `Rencana: Skill `a`, `b` (aktif) | Subagent: ... | Berkas: output/<slug>/ | Cek: out-check <slug>`
  `Kandidat lain di gudang (belum aktif): `x` (hint), `y` (hint)` - HANYA skill berstatus `gudang` dari hasil skill-find (jalankan dulu); skill yang sudah aktif ditulis di bagian Skill, bukan kandidat; maks. 3; tulis "tidak ada" bila kosong.
  `Rekomendasi: 1B 2A ...` lalu `Balas: GAS | kode (1A 2B ...) | +nama (pakai sementara) | -nama (batalkan) | lihat <kata> | pasang <url>`
- Membaca balasan (toleran): GAS atau ok = semua [Rekomendasi]; `1A`, `1a`, `1-a`, `1 a`; nomor tanpa jawaban atau kode di luar rentang = [Rekomendasi]; boleh campur ("GAS kecuali 3D"). `+nama` = `skill-show nama` lalu pakai untuk tugas ini; `-nama` = keluarkan dari rencana; `lihat <kata>` = `skill-find`, tampilkan maks. 5, tanya lagi (maks. 2 kali); `pasang <url>` = `skill-add <url>`, tampilkan laporan, minta pengguna menjalankan `--apply` sendiri.
- Tulis satu baris `Terbaca: 1A 2C ...` lalu kerjakan. Jangan bertanya lagi kecuali ada hal yang menghambat; maks. 1 klarifikasi format.
Topik soal: coding = hasil akhir, batasan (stack, file), cara verifikasi, cakupan, risiko | konten = platform, audiens, tujuan, nada, ajakan, format | video = tujuan, durasi dan rasio, gaya visual, narasi dan audio, penutup, aset brand, cara render.
Opsi jawaban TIDAK boleh mengarang manfaat atau syarat produk (denda, bunga, plafon, persetujuan, pencairan); pakai hanya yang disebut pengguna, atau {{isi data}}.
Keputusan arsitektur atau produk besar: skill `grill-me`, hanya bila diminta.

Contoh (2 dari 5 soal):
1) Tujuan utama?
A. Ajak bayar sebelum jatuh tempo [Rekomendasi]
B. Jelaskan manfaat bayar tepat waktu
C. Kenalkan fitur pengingat
D. Kampanye reward (ide baru)
E. Lainnya (tulis sendiri)
2) Durasi dan rasio?
A. 15 dtk, 9:16
B. 30 dtk, 9:16 [Rekomendasi]
...

## 2. Single source of truth (konten dan video)
Setelah Gate 1 terjawab, tulis output/<slug>/brief.json dan master-script.md lebih dulu. brief.json wajib: slug, ver, updated, mode, topic; disarankan: answers (kode jawaban), skills (yang dipakai), status (draft, in_progress, done), next (langkah berikutnya, 1 kalimat). Revisi master-script.md = naikkan ver.
Buat brief.json dengan perintah (jangan menulis manual): `brief new <slug> <mode> "<topik>" --answers "<kode>" --skills a,b` (mode persis coding, konten, atau video). Revisi master-script.md: `brief bump <slug>`; selesai: `brief done <slug>`. Bila perintah tak tersedia, tulis manual: mode persis coding/konten/video (huruf kecil), updated dari `date +%F`, status done bila selesai.
"Lanjutkan <slug>": baca hanya brief.json lalu master-script.md, tulis 3 baris status, kerjakan `next`.

## 3. Gate 2 dan turunan
Jika turunan yang akan dibuat >= 3: balas nama berkas + ringkasan 3 baris, lalu tunggu `LANJUT` atau revisi 1 baris. Jika < 3: langsung kerjakan.
Setiap turunan .md memuat baris `source: master-script.md@ver=N`; remotion-props.json memuat `"ver": N`. Turunan merujuk master-script.md, bukan riwayat chat.

## 4. Delegasi
Edit kecil atau 1 caption: kerjakan langsung. Scope besar: scout (jelajah), reviewer (diff dan risiko), drafter (tulis berkas). Minta hasil maks. 10 baris. Maks. 2 skill aktif per tugas selain yang dipilih pengguna lewat +nama.

## 5. Kepatuhan, macet, penutup
Kredit/BPR: hindari klaim "aman", "terpercaya", "pasti cair", serta rujukan atau logo OJK atau LPS.
Setelah 2 percobaan perbaikan gagal: berhenti, laporkan penyebab dan pilihan.
Hasil panjang ke berkas. Sebelum menyatakan selesai atau patuh, jalankan `out-check <slug>` dan tempel baris hasilnya; jika FAIL, perbaiki lalu ulangi. Dilarang mengklaim patuh sebelum PASS, dan dilarang mengganti out-check dengan pemeriksaan buatan sendiri. Tutup dengan 1 baris: apa yang selesai dan apa yang belum diperiksa.
