# DataVault Cloud Storage

Aplikasi penyimpanan berbagai jenis file berbasis HTML, CSS, JavaScript, GitHub Pages, dan Supabase Storage.

## Status integrasi

- [x] Aplikasi frontend tersimpan sebagai `index.html` di branch `main`.
- [x] Workflow GitHub Pages tersedia di `.github/workflows/pages.yml`.
- [x] Skrip keamanan Storage tersedia di `supabase-setup.sql`.
- [ ] GitHub Pages perlu diaktifkan sekali melalui pengaturan repository.
- [ ] Project Supabase, bucket, dan autentikasi perlu dikonfigurasi oleh pemilik akun.

## Publikasi website di GitHub Pages

1. Buka repository: https://github.com/teguhaprianto24/datavault.
2. Pilih **Settings → Pages**.
3. Pada **Build and deployment → Source**, pilih **GitHub Actions**.
4. Buka tab **Actions**, pilih workflow **Deploy DataVault to GitHub Pages**, lalu klik **Run workflow** jika belum berjalan otomatis.
5. Tunggu hingga workflow berstatus **Success**.

Setelah berhasil, alamat website yang direncanakan:
https://teguhaprianto24.github.io/datavault./

Catatan: percobaan deployment pertama gagal pada langkah Configure Pages karena workflow tidak memiliki izin untuk membuat situs Pages secara otomatis. Mengaktifkan Source = GitHub Actions di Settings adalah langkah manual yang dibutuhkan. Setelah itu workflow dapat dijalankan ulang.

## Hubungkan Supabase Storage

1. Buat project di https://supabase.com/.
2. Di dashboard project, buka **SQL Editor → New query**.
3. Salin dan jalankan seluruh isi file `supabase-setup.sql`. Skrip membuat bucket private `datavault` dan policy agar setiap pengguna hanya bisa mengelola file di direktori UID miliknya.
4. Di **Authentication → Providers**, aktifkan Email/Password.
5. Buka **Project Settings → API** (atau API Keys), salin **Project URL** dan **anon / publishable key**.
6. Setelah website dibuka, masuk ke menu **Konfigurasi** dan masukkan kedua nilai tersebut. Bucket name: `datavault`.
7. Klik **Simpan & Hubungkan**, lalu daftar akun dan masuk.

**Keamanan:** gunakan hanya anon/publishable key di browser. Jangan pernah memasukkan `service_role` key atau secret key ke file HTML, GitHub, atau chat.

## Cara kerja

- GitHub Pages meng-host frontend (website).
- Supabase Auth mengelola akun pengguna.
- Supabase Storage menyimpan file yang diunggah.
- Path file disusun sebagai `<user-uid>/<timestamp>_<nama-file>`.
- Bucket bersifat private; akses file mengikuti kebijakan Storage.

## Batasan versi saat ini

Folder saat ini direpresentasikan sebagai struktur path saat file disimpan; pembuatan folder kosong melalui tombol masih bersifat penanda UI. Metadata daftar file dibaca dari Supabase Storage. Untuk deployment production, sebaiknya ditambahkan tabel metadata, pagination, batas ukuran file, validasi tipe MIME, dan fitur berbagi file yang aman.
