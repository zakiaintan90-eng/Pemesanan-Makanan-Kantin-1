# Skrip SQL Pembuatan Tabel & Data Awal Sistem Kasir

Skrip berikut digunakan untuk membuat struktur tabel (`pengguna`, `kategori`, `barang`, `transaksi`, dan `detail_transaksi`) beserta relasi *Foreign Key* dan data awal di dalam database **`db_sistem_kasir`**.

```sql
DROP TABLE IF EXISTS detail_transaksi, transaksi, barang, kategori, pengguna;

CREATE TABLE pengguna (
    id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
    nama_lengkap VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    peran ENUM('admin', 'kasir') NOT NULL
);

CREATE TABLE kategori (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE barang (
    kode_barang VARCHAR(20) PRIMARY KEY,
    id_kategori INT NOT NULL,
    nama_barang VARCHAR(120) NOT NULL,
    harga_beli DECIMAL(12, 2) NOT NULL,
    harga_jual DECIMAL(12, 2) NOT NULL,
    stok INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_barang_kategori
        FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE transaksi (
    no_transaksi VARCHAR(25) PRIMARY KEY,
    id_pengguna INT NOT NULL,
    waktu_transaksi DATETIME NOT NULL,
    total_harga DECIMAL(12, 2) NOT NULL,
    uang_bayar DECIMAL(12, 2) NOT NULL,
    uang_kembali DECIMAL(12, 2) NOT NULL,
    CONSTRAINT fk_transaksi_pengguna
        FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE detail_transaksi (
    id_detail INT AUTO_INCREMENT PRIMARY KEY,
    no_transaksi VARCHAR(25) NOT NULL,
    kode_barang VARCHAR(20) NOT NULL,
    harga_satuan DECIMAL(12, 2) NOT NULL,
    jumlah_beli INT NOT NULL,
    subtotal DECIMAL(12, 2) NOT NULL,
    CONSTRAINT fk_detail_transaksi
        FOREIGN KEY (no_transaksi) REFERENCES transaksi(no_transaksi)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detail_barang
        FOREIGN KEY (kode_barang) REFERENCES barang(kode_barang)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO pengguna (nama_lengkap, username, password_hash, peran) VALUES
('Administrator Kantin', 'admin', '$2y$10$contohHashPasswordAdmin1234567890', 'admin'),
('Kasir Kantin 01', 'kasir1', '$2y$10$contohHashPasswordKasir1234567890', 'kasir');

INSERT INTO kategori (nama_kategori) VALUES
('Makanan'),
('ATK');

INSERT INTO barang (kode_barang, id_kategori, nama_barang, harga_beli, harga_jual, stok) VALUES
('BRG-01', 1, 'Nasi Goreng Kantin', 10000.00, 15000.00, 20),
('BRG-02', 2, 'Pulpen Tinta Hitam', 2000.00, 3500.00, 30),
('BRG-03', 1, 'Mie Ayam Bakso', 9000.00, 13000.00, 15);
```