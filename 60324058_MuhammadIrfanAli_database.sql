-- Tugas 2: Desain Database Lengkap
-- File template: NIM_Nama_database.sql
-- DBMS: MySQL 8+

CREATE DATABASE IF NOT EXISTS perpustakaan_lengkap
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE perpustakaan_lengkap;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

-- Aman untuk import ulang di phpMyAdmin
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS buku;
DROP TABLE IF EXISTS rak;
DROP TABLE IF EXISTS penerbit;
DROP TABLE IF EXISTS kategori_buku;
SET FOREIGN_KEY_CHECKS = 1;

-- =========================
-- 1) CREATE TABLE
-- =========================

CREATE TABLE IF NOT EXISTS kategori_buku (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL UNIQUE,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_deleted TINYINT NOT NULL DEFAULT 0,
    deleted_at TIMESTAMP NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS penerbit (
    id_penerbit INT AUTO_INCREMENT PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL,
    alamat TEXT,
    telepon VARCHAR(15),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_deleted TINYINT NOT NULL DEFAULT 0,
    deleted_at TIMESTAMP NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bonus: tabel rak
CREATE TABLE IF NOT EXISTS rak (
    id_rak INT AUTO_INCREMENT PRIMARY KEY,
    kode_rak VARCHAR(20) NOT NULL UNIQUE,
    nama_rak VARCHAR(100) NOT NULL,
    lokasi VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_deleted TINYINT NOT NULL DEFAULT 0,
    deleted_at TIMESTAMP NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS buku (
    id_buku INT AUTO_INCREMENT PRIMARY KEY,
    kode_buku VARCHAR(20) NOT NULL UNIQUE,
    judul VARCHAR(200) NOT NULL,
    id_kategori INT NOT NULL,
    pengarang VARCHAR(100) NOT NULL,
    id_penerbit INT NOT NULL,
    tahun_terbit INT NOT NULL,
    isbn VARCHAR(20) DEFAULT NULL,
    harga DECIMAL(10,2) NOT NULL,
    stok INT UNSIGNED NOT NULL DEFAULT 0,
    id_rak INT DEFAULT NULL,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_deleted TINYINT NOT NULL DEFAULT 0,
    deleted_at TIMESTAMP NULL,
    CONSTRAINT fk_buku_kategori
        FOREIGN KEY (id_kategori) REFERENCES kategori_buku (id_kategori)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_buku_penerbit
        FOREIGN KEY (id_penerbit) REFERENCES penerbit (id_penerbit)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_buku_rak
        FOREIGN KEY (id_rak) REFERENCES rak (id_rak)
        ON UPDATE CASCADE
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE INDEX idx_buku_judul ON buku (judul);
CREATE INDEX idx_buku_pengarang ON buku (pengarang);
CREATE INDEX idx_buku_tahun ON buku (tahun_terbit);

-- =========================
-- 2) INSERT DATA SAMPLE
-- =========================

-- Minimal 5 kategori
INSERT INTO kategori_buku (nama_kategori, deskripsi) VALUES
('Programming', 'Buku terkait pemrograman dan pengembangan software'),
('Database', 'Buku tentang konsep, desain, dan optimasi basis data'),
('Web Design', 'Buku desain antarmuka, UX, dan front-end web'),
('Networking', 'Buku jaringan komputer dan administrasi jaringan'),
('Data Science', 'Buku analisis data, statistik, dan machine learning'),
('Mobile Development', 'Buku pengembangan aplikasi mobile');

-- Minimal 5 penerbit
INSERT INTO penerbit (nama_penerbit, alamat, telepon, email) VALUES
('Informatika', 'Jl. Cendekia No. 10, Bandung', '0221234567', 'cs@informatika.co.id'),
('Graha Ilmu', 'Jl. Kaliurang Km 8, Yogyakarta', '0274555123', 'info@grahailmu.co.id'),
('Andi Publisher', 'Jl. Beo 38-40, Yogyakarta', '0274567890', 'marketing@andipublisher.com'),
('Elex Media Komputindo', 'Jl. Palmerah Selatan 22-28, Jakarta', '02153650110', 'elex@gramedia.com'),
('Gramedia Widiasarana', 'Jl. Panjang No. 8A, Jakarta', '02153650111', 'widiasarana@gramedia.com');

-- Bonus: data rak
INSERT INTO rak (kode_rak, nama_rak, lokasi) VALUES
('RAK-PRG', 'Rak Programming', 'Lantai 1 - Area A'),
('RAK-DB', 'Rak Database', 'Lantai 1 - Area B'),
('RAK-WEB', 'Rak Web Design', 'Lantai 2 - Area C'),
('RAK-NET', 'Rak Networking', 'Lantai 2 - Area D'),
('RAK-MIX', 'Rak Data Science & Mobile', 'Lantai 3 - Area E');

-- Minimal 15 buku dengan relasi benar
INSERT INTO buku (
    kode_buku, judul, id_kategori, pengarang, id_penerbit,
    tahun_terbit, isbn, harga, stok, id_rak, deskripsi
) VALUES
('BK-001', 'Pemrograman PHP untuk Pemula', 1, 'Budi Raharjo', 1, 2023, '978-602-1200-01-1', 98000.00, 20, 1, 'Panduan dasar PHP dari nol hingga mahir dasar'),
('BK-002', 'Mastering MySQL Database', 2, 'Andi Nugroho', 2, 2022, '978-602-1200-02-8', 105000.00, 12, 2, 'Administrasi, tuning, dan optimasi MySQL'),
('BK-003', 'Laravel Framework Advanced', 1, 'Siti Aminah', 1, 2024, '978-602-1200-03-5', 131000.00, 13, 1, 'Teknik advanced development dengan Laravel'),
('BK-004', 'Web Design Principles', 3, 'Dedi Santoso', 3, 2023, '978-602-1200-04-2', 93500.00, 15, 3, 'Prinsip desain web modern dan konsisten'),
('BK-005', 'Dasar Jaringan Komputer', 4, 'Rina Kurnia', 5, 2021, '978-602-1200-05-9', 87000.00, 9, 4, 'Konsep dasar jaringan komputer untuk mahasiswa'),
('BK-006', 'PHP Web Services', 1, 'Budi Raharjo', 1, 2024, '978-602-1200-06-6', 94500.00, 17, 1, 'Membangun RESTful API menggunakan PHP'),
('BK-007', 'PostgreSQL Advanced', 2, 'Ahmad Yani', 2, 2024, '978-602-1200-07-3', 115000.00, 7, 2, 'Materi lanjutan PostgreSQL untuk skala enterprise'),
('BK-008', 'JavaScript Modern', 1, 'Siti Aminah', 4, 2023, '978-602-1200-08-0', 80000.00, 5, 1, 'Fitur modern JavaScript ES6+ dan praktik terbaik'),
('BK-009', 'React Native Development', 6, 'Ahmad Yani', 4, 2024, '978-602-1200-09-7', 141750.00, 10, 5, 'Membangun aplikasi mobile lintas platform'),
('BK-010', 'UI/UX untuk Web', 3, 'Intan Pratiwi', 4, 2022, '978-602-1200-10-3', 92000.00, 8, 3, 'Perancangan pengalaman pengguna untuk aplikasi web'),
('BK-011', 'Machine Learning Dasar', 5, 'Dion Pramana', 5, 2024, '978-602-1200-11-0', 150000.00, 6, 5, 'Pengenalan machine learning dan implementasi praktis'),
('BK-012', 'Data Visualization dengan Python', 5, 'Maya Putri', 1, 2025, '978-602-1200-12-7', 138000.00, 11, 5, 'Visualisasi data dengan Matplotlib dan Seaborn'),
('BK-013', 'Mikrotik untuk Pemula', 4, 'Fajar Hidayat', 3, 2023, '978-602-1200-13-4', 99000.00, 14, 4, 'Konfigurasi dasar router Mikrotik untuk jaringan kecil'),
('BK-014', 'Keamanan Jaringan Lanjut', 4, 'Nanda Saputra', 2, 2025, '978-602-1200-14-1', 162000.00, 4, 4, 'Strategi pengamanan jaringan tingkat lanjut'),
('BK-015', 'Optimasi Query SQL', 2, 'Rizky Mahendra', 5, 2024, '978-602-1200-15-8', 126000.00, 16, 2, 'Teknik optimasi query SQL untuk performa tinggi');

-- =========================
-- 3) STORED PROCEDURE (BONUS)
-- =========================

DROP PROCEDURE IF EXISTS sp_tambah_buku;
DROP PROCEDURE IF EXISTS sp_update_stok_buku;
DROP PROCEDURE IF EXISTS sp_soft_delete_buku;

DELIMITER //

CREATE PROCEDURE sp_tambah_buku (
    IN p_kode_buku VARCHAR(20),
    IN p_judul VARCHAR(200),
    IN p_id_kategori INT,
    IN p_pengarang VARCHAR(100),
    IN p_id_penerbit INT,
    IN p_tahun_terbit INT,
    IN p_isbn VARCHAR(20),
    IN p_harga DECIMAL(10,2),
    IN p_stok INT,
    IN p_id_rak INT,
    IN p_deskripsi TEXT
)
BEGIN
    INSERT INTO buku (
        kode_buku, judul, id_kategori, pengarang, id_penerbit,
        tahun_terbit, isbn, harga, stok, id_rak, deskripsi
    ) VALUES (
        p_kode_buku, p_judul, p_id_kategori, p_pengarang, p_id_penerbit,
        p_tahun_terbit, p_isbn, p_harga, p_stok, p_id_rak, p_deskripsi
    );
END //

CREATE PROCEDURE sp_update_stok_buku (
    IN p_id_buku INT,
    IN p_stok_baru INT
)
BEGIN
    UPDATE buku
    SET stok = p_stok_baru,
        updated_at = CURRENT_TIMESTAMP
    WHERE id_buku = p_id_buku
      AND is_deleted = 0;
END //

CREATE PROCEDURE sp_soft_delete_buku (
    IN p_id_buku INT
)
BEGIN
    UPDATE buku
    SET is_deleted = 1,
        deleted_at = CURRENT_TIMESTAMP,
        updated_at = CURRENT_TIMESTAMP
    WHERE id_buku = p_id_buku
      AND is_deleted = 0;
END //

DELIMITER ;

-- =========================
-- 4) QUERY WAJIB
-- =========================

-- 4.1 JOIN: tampilkan buku dengan nama kategori dan penerbit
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

-- 4.2 Jumlah buku per kategori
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

-- 4.3 Jumlah buku per penerbit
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

-- 4.4 Buku dengan detail lengkap (kategori + penerbit + rak)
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

-- =========================
-- 5) CONTOH EKSEKUSI PROCEDURE (OPSIONAL)
-- =========================
-- CALL sp_update_stok_buku(1, 25);
-- CALL sp_soft_delete_buku(15);
