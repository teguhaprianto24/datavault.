# DataVault Cloud Storage

Aplikasi penyimpanan file berbasis HTML, CSS, JavaScript, GitHub Pages, dan Supabase Storage.

## Publikasi website
Repository ini berisi workflow GitHub Actions di `.github/workflows/pages.yml` untuk menerbitkan website ke GitHub Pages saat ada push ke branch `main`.

Pada GitHub, buka **Settings → Pages**. Bila diminta memilih sumber deployment, pilih **GitHub Actions**. Setelah workflow berhasil, website tersedia di:

`https://teguhaprianto24.github.io/datavault./`

## Hubungkan Supabase
1. Buat project Supabase.
2. Buat bucket Storage bernama `datavault` dan biarkan private.
3. Di aplikasi, buka **Konfigurasi** lalu masukkan Project URL dan anon/publishable key.
4. Aktifkan Auth Email/Password di Supabase.
5. Tambahkan policy Storage pada `storage.objects` agar user yang login hanya bisa membaca, mengunggah, dan menghapus objek di folder dengan nama UID miliknya.

Contoh prinsip policy (sesuaikan bucket dan operasi):
`bucket_id = 'datavault' AND (storage.foldername(name))[1] = auth.uid()::text`

Gunakan policy terpisah untuk SELECT, INSERT, dan DELETE. Jangan pernah menaruh `service_role` key di aplikasi browser.

## Catatan
GitHub Pages hanya meng-host file frontend. File pengguna disimpan di Supabase Storage. Koneksi Supabase belum otomatis aktif sampai konfigurasi project dan policy ditetapkan.
