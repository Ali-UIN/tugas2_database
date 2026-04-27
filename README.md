# Tugas 2 Database Perpustakaan

Nama: Muhammad Irfan Ali  
NIM: 60324058

## Deskripsi Singkat
Repository ini berisi hasil tugas desain database perpustakaan menggunakan MySQL.  
Database mencakup tabel kategori buku, penerbit, buku, dan bonus tabel rak.

## Isi Repository
- [60324058_MuhammadIrfanAli_database.sql](60324058_MuhammadIrfanAli_database.sql)
- [erd_perpustakaan.png](erd_perpustakaan.png)
- Folder [images](images) untuk dokumentasi screenshot.

## Cara Menjalankan
1. Buka phpMyAdmin.
2. Import file SQL: [60324058_MuhammadIrfanAli_database.sql](60324058_MuhammadIrfanAli_database.sql).
3. Pilih database perpustakaan_lengkap.
4. Jalankan query pada bagian bawah README ini jika diperlukan.

## Query Struktur dan Data

### Struktur semua tabel

```sql
DESCRIBE kategori_buku;
DESCRIBE penerbit;
DESCRIBE rak;
DESCRIBE buku;
```

### Data di setiap tabel

```sql
SELECT * FROM kategori_buku ORDER BY id_kategori;
SELECT * FROM penerbit ORDER BY id_penerbit;
SELECT * FROM rak ORDER BY id_rak;
SELECT * FROM buku ORDER BY id_buku;
```

## Query JOIN dan Rekap

### 1. Buku dengan kategori dan penerbit

```sql
SELECT
  b.id_buku,
  b.kode_buku,
  b.judul,
  k.nama_kategori,
  p.nama_penerbit,
  b.pengarang,
  b.tahun_terbit,
  b.harga,
  b.stok
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
WHERE b.is_deleted = 0
  AND k.is_deleted = 0
  AND p.is_deleted = 0
ORDER BY b.id_buku;
```

### 2. Jumlah buku per kategori

```sql
SELECT
  k.id_kategori,
  k.nama_kategori,
  COUNT(b.id_buku) AS jumlah_buku
FROM kategori_buku k
LEFT JOIN buku b
  ON b.id_kategori = k.id_kategori
 AND b.is_deleted = 0
WHERE k.is_deleted = 0
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY jumlah_buku DESC, k.nama_kategori;
```

### 3. Jumlah buku per penerbit

```sql
SELECT
  p.id_penerbit,
  p.nama_penerbit,
  COUNT(b.id_buku) AS jumlah_buku
FROM penerbit p
LEFT JOIN buku b
  ON b.id_penerbit = p.id_penerbit
 AND b.is_deleted = 0
WHERE p.is_deleted = 0
GROUP BY p.id_penerbit, p.nama_penerbit
ORDER BY jumlah_buku DESC, p.nama_penerbit;
```

### 4. Detail lengkap buku

```sql
SELECT
  b.id_buku,
  b.kode_buku,
  b.judul,
  b.pengarang,
  b.tahun_terbit,
  b.isbn,
  b.harga,
  b.stok,
  b.deskripsi,
  k.nama_kategori,
  p.nama_penerbit,
  p.alamat AS alamat_penerbit,
  p.telepon,
  p.email,
  r.kode_rak,
  r.nama_rak,
  r.lokasi
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
LEFT JOIN rak r ON b.id_rak = r.id_rak
WHERE b.is_deleted = 0
  AND k.is_deleted = 0
  AND p.is_deleted = 0
ORDER BY b.judul;
```

## ERD

![ERD Perpustakaan](erd_perpustakaan.png)

## Dokumentasi Screenshot

![Dokumentasi 1](images/1.png)
![Dokumentasi 2](images/2.png)
![Dokumentasi 3](images/3.png)
![Dokumentasi 4](images/4.png)
![Dokumentasi 5](images/5.png)
![Dokumentasi 6](images/6.png)
![Dokumentasi 7](images/7.png)
![Dokumentasi 8](images/8.png)
![Dokumentasi 9](images/9.png)
![Dokumentasi 10](images/10.png)
![Dokumentasi 11](images/11.png)
![Dokumentasi 12](images/12.png)
![Dokumentasi 13](images/13.png)
![Dokumentasi 14](images/14.png)
