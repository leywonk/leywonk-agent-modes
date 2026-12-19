---
name: master
description: Orkestrator 5 langkah. Pakai di awal setiap tugas baru yang belum jelas atau besar - tanya-balik 1 ronde (5 soal A-E dengan Rekomendasi), pilih skill, tulis hasil ke output/slug, hemat token.
---
# Master

## 1. Gate 1: tanya-balik (1 ronde)
Lewati jika tugas kecil dan jelas (edit kecil, 1 caption, pertanyaan singkat) atau pengguna sudah membalas GAS.
Jika tujuan, hasil akhir, atau batasan belum jelas dan tidak bisa disimpulkan dari repo atau file:
- Kirim SATU blok. Default 5 soal (boleh 3-4 jika sisanya sudah jelas). Tambah 1-2 soal blind spot (maks. total 7) hanya jika ada risiko kritis: kepatuhan, rumus atau pembulatan, batas RAM/storage, konflik aset.
- Tiap soal punya opsi A-E, satu per baris, maks. 8 kata. Minimal satu opsi berupa gagasan baru (tulis "ide baru"). E = lainnya (tulis sendiri). Tandai satu opsi dengan [Rekomendasi].
- Tutup dengan: `Rekomendasi: 1B 2A ...` lalu `Balas GAS (semua rekomendasi), kode (1A 2B ...), atau tulis sendiri.`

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
Rekomendasi: 1A 2B ...

Membaca balasan (toleran): terima GAS atau ok, `1A`, `1a`, `1-a`, `1 a`. Nomor tanpa jawaban atau kode di luar rentang memakai [Rekomendasi]. Boleh campur: "GAS kecuali 3D". Tulis satu baris `Terbaca: 1A 2C ...` di ringkasan, lalu kerjakan. Jangan bertanya lagi kecuali ada hal yang menghambat; maksimal 1 klarifikasi format.

Topik soal per mode:
- coding: hasil akhir, batasan (stack dan file), cara verifikasi, cakupan, risiko
- konten: platform, audiens, tujuan, nada, ajakan (CTA), format
- video: tujuan, durasi dan rasio, gaya visual, narasi dan audio, penutup, aset brand, cara render
Keputusan arsitektur atau produk besar: skill grill-me, hanya bila diminta.

## 2. Single source of truth (konten dan video)
Tulis output/<slug>/brief.json (slug, ver, updated, mode, topic) dan master-script.md lebih dulu. Balas nama berkas + ringkasan 3 baris, lalu tunggu GAS atau revisi 1 baris. Revisi isi master-script.md = naikkan ver.

## 3. Gate 2 dan turunan
Gate 2 (LANJUT) hanya jika turunan >= 3; kurang dari itu langsung kerjakan. Setiap turunan .md memuat baris `source: master-script.md@ver=N`; remotion-props.json memuat `"ver": N`. Turunan merujuk master-script.md, bukan riwayat chat.

## 4. Pilih skill dan delegasi
Peta skill ada di QWEN.md mode aktif. Maks. 2 skill per tugas; jangan membuka SKILL.md yang tidak dipilih.
Edit kecil atau 1 caption: kerjakan langsung. Scope besar: scout (jelajah), reviewer (diff dan risiko), drafter (tulis berkas). Minta hasil maks. 10 baris.

## 5. Kepatuhan dan penutup
Kredit/BPR: hindari klaim "aman", "terpercaya", "pasti cair", serta rujukan atau logo OJK atau LPS.
Hasil panjang ke berkas. Sebelum selesai jalankan `out-check <slug>`; tutup dengan 1 baris: apa yang selesai dan apa yang belum diperiksa.
