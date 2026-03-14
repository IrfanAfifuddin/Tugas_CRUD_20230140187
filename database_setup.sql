-- ============================================
-- STEP 1: Buat Database dan Gunakan Database "spring"
-- ============================================
CREATE DATABASE IF NOT EXISTS spring;
USE spring;

-- ============================================
-- STEP 2: Hapus Tabel Jika Sudah Ada (Clean Re-run)
-- ============================================
DROP TABLE IF EXISTS ktp;

-- ============================================
-- STEP 3: Buat Tabel KTP
-- ============================================
CREATE TABLE ktp (
    id            INT             NOT NULL AUTO_INCREMENT,
    nomorKtp      VARCHAR(16)     NOT NULL,
    namaLengkap   VARCHAR(100)    NOT NULL,
    alamat        VARCHAR(255)    NOT NULL,
    tanggalLahir  DATE            NOT NULL,
    jenisKelamin  VARCHAR(20)     NOT NULL,

    -- Constraints
    PRIMARY KEY (id),
    UNIQUE KEY uk_nomorKtp (nomorKtp),

    -- Check constraints (Note: MySQL 8.0.16+ fully enforces CHECK constraints)
    CONSTRAINT chk_nomorKtp     CHECK (nomorKtp REGEXP '^[0-9]{16}$'),
    CONSTRAINT chk_jenisKelamin CHECK (jenisKelamin IN ('Laki-laki', 'Perempuan'))
)  ENGINE=InnoDB
   DEFAULT CHARSET=utf8mb4
   COLLATE=utf8mb4_unicode_ci
   COMMENT='Tabel data Kartu Tanda Penduduk';

-- ============================================
-- STEP 4: Insert Sample Data (5 Baris)
-- ============================================
INSERT INTO ktp (nomorKtp, namaLengkap, alamat, tanggalLahir, jenisKelamin) VALUES
('3273010101900001', 'Budi Santoso', 'Jl. Merdeka No. 1, Jakarta Pusat', '1990-01-01', 'Laki-laki'),
('3273010202920002', 'Siti Aminah', 'Jl. Sudirman No. 10, Bandung', '1992-02-02', 'Perempuan'),
('3273010303850003', 'Andi Hidayat', 'Jl. Ahmad Yani No. 5, Surabaya', '1985-03-03', 'Laki-laki'),
('3273010404950004', 'Rini Melati', 'Jl. Diponegoro No. 8, Yogyakarta', '1995-04-04', 'Perempuan'),
('3273010505880005', 'Joko Susilo', 'Jl. Pahlawan No. 15, Semarang', '1988-05-05', 'Laki-laki');

-- ============================================
-- STEP 5: Verifikasi Tabel dan Data
-- ============================================
-- Menampilkan struktur tabel
DESCRIBE ktp;

-- Menampilkan seluruh data
SELECT * FROM ktp;
