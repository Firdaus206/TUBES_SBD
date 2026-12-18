# Sistem Basis Data Konsinyasi — Berkah Jaya

Tugas Besar mata kuliah **Sistem Basis Data** (STITEK Bontang) mengenai perancangan dan implementasi basis data penjualan konsinyasi jajanan pasar usaha **Berkah Jaya** di **Toko Roti Citarasa**.

- **Penyusun:** Rafki Firdaus Alfandi Syam (202512027)
- **Kelas:** Teknik Informatika Pagi
- **Dosen Pengampu:** Ir. Abadi Nugroho, S.Kom., M.Kom.
- **DBMS:** MariaDB / MySQL (kompatibel dengan phpMyAdmin & CLI)

## Struktur Folder

- `database/berkah_jaya_sbd.sql` — hasil *dump* lengkap database dari phpMyAdmin.
- `sql/01_ddl_create_tables.sql` — pembuatan database dan tabel relasional (3NF).
- `sql/02_dml_insert_data.sql` — data awal `toko`, `kue`, `setoran`, dan `detail_setoran`.
- `sql/03_queries_dml_join.sql` — contoh `SELECT`, simulasi `UPDATE`/`DELETE`, dan `query JOIN`.
- `docs/` — laporan tugas besar (`.docx`) dan diagram ERD.

## Skema Tabel (3NF)

- `toko` (`id_toko` PK, `nama_toko`, `alamat_toko`, `no_telp`)
- `kue` (`kode_kue` PK, `nama_kue`, `kategori`, `harga_titip`)
- `setoran` (`no_setoran` PK, `id_toko` FK, `tgl_setor`, `total_setoran`, `status_bayar`)
- `detail_setoran` (`id_detail` PK, `no_setoran` FK, `kode_kue` FK, `qty_titip`, `qty_terjual`, `qty_sisa`, `subtotal`)

## Cara Import Database

1. Buka **phpMyAdmin** (`http://localhost/phpmyadmin`) atau terminal MySQL/MariaDB.
2. Buat database `berkah_jaya_sbd` (jika belum ada).
3. Import file `database/berkah_jaya_sbd.sql` (atau jalankan lewat CLI: `mysql -u root -p berkah_jaya_sbd < database/berkah_jaya_sbd.sql`).
