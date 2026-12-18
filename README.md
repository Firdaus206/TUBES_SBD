# Sistem Basis Data Konsinyasi — Berkah Jaya

Tugas Besar mata kuliah **Sistem Basis Data** (STITEK Bontang) mengenai perancangan dan implementasi basis data penjualan konsinyasi jajanan pasar usaha **Berkah Jaya** di **Toko Roti Citarasa**.

- **Penyusun:** Rafki Firdaus Alfandi Syam (202512027)
- **Kelas:** Teknik Informatika Pagi
- **Dosen Pengampu:** Ir. Abadi Nugroho, S.Kom., M.Kom.
- **DBMS:** MariaDB / MySQL (kompatibel dengan phpMyAdmin & CLI)

## Isi Repository

- `README.md` — dokumentasi singkat proyek dan panduan import database.
- `berkah_jaya_sbd.sql` — hasil *dump* lengkap database dari phpMyAdmin (struktur tabel, *foreign key*, dan data awal).

## Skema Tabel (3NF)

- `toko` (`id_toko` PK, `nama_toko`, `alamat_toko`, `no_telp`)
- `kue` (`kode_kue` PK, `nama_kue`, `kategori`, `harga_titip`)
- `setoran` (`no_setoran` PK, `id_toko` FK, `tgl_setor`, `total_setoran`, `status_bayar`)
- `detail_setoran` (`id_detail` PK, `no_setoran` FK, `kode_kue` FK, `qty_titip`, `qty_terjual`, `qty_sisa`, `subtotal`)

## Cara Import Database

1. Buka **phpMyAdmin** (`http://localhost/phpmyadmin`) atau terminal MySQL/MariaDB.
2. Buat database `berkah_jaya_sbd` (jika belum ada).
3. Import file `berkah_jaya_sbd.sql` lewat tab **Import** di phpMyAdmin, atau jalankan lewat CLI:
   ```bash
   mysql -u root -p berkah_jaya_sbd < berkah_jaya_sbd.sql
