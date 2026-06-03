CREATE DATABASE perpustakaan_project;
USE perpustakaan_project;


CREATE TABLE pengguna (
id_pengguna INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nama_lengkap VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
pass VARCHAR(255) NOT NULL,
no_telepon VARCHAR(20),
peran ENUM('admin', 'pustakawan', 'anggota') NOT NULL DEFAULT 'anggota',
status_usr ENUM('aktif', 'nonaktif', 'diblokir') NOT NULL DEFAULT 'aktif',
tgl_berakhir DATE
);

CREATE TABLE kategori (
id_kategori INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nama_kategori VARCHAR(100) NOT NULL,
deskripsi TEXT
);

CREATE TABLE buku (
id_buku INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_kategori INT NOT NULL,
judul VARCHAR(255) NOT NULL,
penulis VARCHAR(150) NOT NULL,
penerbit VARCHAR(150),
isbn VARCHAR(25) UNIQUE,
tahun_terbit YEAR,
bahasa VARCHAR(50) DEFAULT 'Indonesia',
jenis ENUM('fisik', 'digital', 'keduanya') NOT NULL DEFAULT 'fisik',
FOREIGN KEY (id_kategori) REFERENCES kategori(id_kategori)
ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE buku_fisik (
id_fisik INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_buku INT NOT NULL,
kode_fisik VARCHAR(30) NOT NULL UNIQUE,
kondisi ENUM('baik', 'rusak_ringan', 'rusak_berat') NOT NULL DEFAULT 'baik',
status_buku ENUM('tersedia', 'dipinjam', 'rusak', 'hilang') NOT NULL DEFAULT 'tersedia',
tgl_masuk DATE NOT NULL,
FOREIGN KEY (id_buku) REFERENCES buku(id_buku) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE file_digital (
id_file INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_buku INT NOT NULL,
format_file ENUM('PDF', 'EPUB', 'MOBI') NOT NULL,
ukuran_mb DECIMAL(8,2),
url_file VARCHAR(500) NOT NULL,
FOREIGN KEY (id_buku) REFERENCES buku(id_buku)
ON DELETE CASCADE ON UPDATE CASCADE
);


CREATE TABLE peminjaman (
id_peminjaman INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_pengguna INT NOT NULL,
id_fisik INT NOT NULL,
disetujui_oleh INT,
tgl_pinjam DATE NOT NULL,
tgl_jatuh_tempo DATE NOT NULL,
tgl_kembali DATE,
status_peminjaman ENUM('dipinjam', 'dikembalikan', 'terlambat') NOT NULL DEFAULT 'dipinjam',
FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT ON UPDATE CASCADE,
FOREIGN KEY (id_fisik) REFERENCES buku_fisik(id_fisik) ON DELETE RESTRICT ON UPDATE CASCADE,
FOREIGN KEY (disetujui_oleh) REFERENCES pengguna(id_pengguna) ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE akses_digital (
id_akses INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_pengguna INT NOT NULL,
id_file INT NOT NULL,
tgl_akses DATETIME NOT NULL,
durasi_menit INT NOT NULL DEFAULT 0,
FOREIGN KEY (id_pengguna) REFERENCES pengguna(id_pengguna) ON DELETE CASCADE ON UPDATE CASCADE,
FOREIGN KEY (id_file) REFERENCES file_digital(id_file) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE denda (
id_denda INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
id_peminjaman INT NOT NULL,
dicatat_oleh INT,
jumlah_denda DECIMAL(10,2) NOT NULL,
status_bayar ENUM('belum_bayar', 'sudah_bayar') NOT NULL DEFAULT 'belum_bayar',
tgl_denda DATE NOT NULL,
tgl_bayar DATE,
FOREIGN KEY (id_peminjaman) REFERENCES peminjaman(id_peminjaman) ON DELETE RESTRICT ON UPDATE CASCADE,
FOREIGN KEY (dicatat_oleh) REFERENCES pengguna(id_pengguna) ON DELETE SET NULL ON UPDATE CASCADE
);



INSERT INTO kategori (nama_kategori, deskripsi) VALUES
('Fiksi', 'Novel dan cerita fiksi umum'),
('Non-Fiksi', 'Buku faktual dan informatif'),
('Sains', 'Ilmu pengetahuan alam dan eksakta'),
('Teknologi', 'Komputer, pemrograman, dan rekayasa'),
('Basis Data', 'Perancangan dan manajemen basis data'),
('Sejarah', 'Buku mengenai peristiwa masa lalu dan sejarah dunia/nasional'),
('Sastra', 'Karya sastra klasik, puisi, dan antologi cerpen'),
('Psikologi', 'Pengembangan diri, perilaku manusia, dan kesehatan mental'),
('Ekonomi', 'Bisnis, keuangan, investasi, dan manajemen'),
('Hukum', 'Peraturan perundang-undangan dan tata hukum'),
('Agama', 'Buku spiritual, teologi, dan bimbingan keagamaan'),
('Seni & Budaya', 'Musik, arsitektur, lukisan, dan kebudayaan daerah'),
('Biografi', 'Kisah hidup tokoh-tokoh inspiratif dunia dan nasional'),
('Kesehatan', 'Kedokteran, nutrisi, olahraga, dan gaya hidup sehat'),
('Anak-anak', 'Buku cerita, dongeng, dan edukasi anak');

INSERT INTO pengguna (nama_lengkap, email, pass, no_telepon, peran, status_usr, tgl_berakhir) VALUES
('Super Admin', 'admin@perpustakaan.id', 'hash_admin', '08500000001', 'admin', 'aktif', NULL),
('Budi Santoso', 'budi@perpustakaan.id', 'hash_budi', '085200000002', 'pustakawan', 'aktif', NULL),
('Citra', 'citra@mail.com', 'hash_citra', '085200000003', 'anggota', 'aktif', '2026-12-31'),
('Doni Salmanan', 'doni@mail.com', 'hash_doni', '085200000004', 'anggota', 'aktif', '2026-06-30'),
('Eka Wulandari', 'eka@mail.com', 'hash_eka', '085200000005', 'anggota', 'diblokir', '2026-09-15'),
('Fajar Nugraha', 'fajar@perpustakaan.id', 'hash_fajar', '085200000006', 'pustakawan', 'aktif', NULL),
('Gita Permata', 'gita@mail.com', 'hash_gita', '085200000007', 'anggota', 'aktif', '2026-11-15'),
('Hadi Wijaya', 'hadi@mail.com', 'hash_hadi', '085200000008', 'anggota', 'aktif', '2026-11-30'),
('Indah Lestari', 'indah@mail.com', 'hash_indah', '085200000009', 'anggota', 'nonaktif', '2026-05-15'),
('Joko Susilo', 'joko@mail.com', 'hash_joko', '085200000010', 'anggota', 'aktif', '2026-10-01'),
('Kurnia Utama', 'kurnia@mail.com', 'hash_kurnia', '085200000011', 'anggota', 'aktif', '2026-08-20'),
('Larasati', 'laras@mail.com', 'hash_laras', '085200000012', 'anggota', 'diblokir', '2026-04-10'),
('Muhammad Rizky', 'rizky@mail.com', 'hash_rizky', '085200000013', 'anggota', 'aktif', '2026-12-15'),
('Nadia Utami', 'nadia@mail.com', 'hash_nadia', '085200000014', 'anggota', 'aktif', '2026-10-10'),
('Oki Setiawan', 'oki@mail.com', 'hash_oki', '085200000015', 'anggota', 'aktif', '2026-12-25');

INSERT INTO buku (id_kategori, judul, penulis, penerbit, isbn, tahun_terbit, bahasa, jenis) VALUES
(1, 'Ayah', 'Andrea Hirata', 'Bentang Pustaka', '978-602-291-085-6', 2015, 'Indonesia', 'keduanya'),
(1, 'Negeri 5 Menara', 'Ahmad Fuadi', 'Gramedia', '978-979-22-5384-7', 2009, 'Indonesia', 'keduanya'),
(2, 'Filosofi Teras', 'Henry Manampiring', 'Kompas', '978-979-709-408-8', 2018, 'Indonesia', 'keduanya'),
(3, 'Jelajah Alam Semesta', 'Romy Hidayat', 'Erlangga', '978-602-298-123-4', 2017, 'Indonesia', 'fisik'),
(4, 'Pemrograman Web', 'Budi Raharjo', 'Informatika', '978-602-1514-10-3', 2016, 'Indonesia', 'fisik'),
(4, 'Dasar Sistem Tertanam', 'Raharjo dkk', 'Informatika', '978-602-1514-99-9', 2019, 'Indonesia', 'fisik'),
(5, 'SQL untuk Pemula', 'Joni Programmer', 'TechPress', '978-602-888-111-2', 2021, 'Indonesia', 'keduanya'),
(6, 'Sejarah Dunia yang Disembunyikan', 'Jonathan Black', 'Alvabet', '978-979-3062-93-8', 2015, 'Indonesia', 'fisik'),
(8, 'Atomic Habits', 'James Clear', 'Gramedia', '978-602-0633-17-6', 2019, 'Indonesia', 'keduanya'),
(9, 'Pengantar Ekonomi Makro', 'Sadono Sukirno', 'Rajawali Pers', '978-979-421-412-2', 2016, 'Indonesia', 'fisik'),
(11, 'Fiqih Islam', 'Sulaiman Rasjid', 'Sinar Baru', '978-979-576-003-3', 2015, 'Indonesia', 'fisik'),
(13, 'Biografi Mohammad Hatta', 'Deliar Noer', 'Kompas', '978-979-709-612-9', 2012, 'Indonesia', 'fisik'),
(14, 'Can\'t Hurt Me', 'David Goggins', 'Lioncrest', '978-154-4512-28-0', 2018, 'Inggris', 'digital'),
(15, 'Kumpulan Dongeng Nusantara', 'Suryadi', 'Erlangga', '978-602-298-999-0', 2020, 'Indonesia', 'fisik'),
(5, 'Mastering MySQL 8', 'Alex Newman', 'OReilly', '978-149-204-121-5', 2022, 'Inggris', 'digital');

INSERT INTO buku_fisik (id_buku, kode_fisik, kondisi, status_buku, tgl_masuk) VALUES
(1, 'FIS-001-A', 'baik', 'dipinjam', '2026-01-15'),
(1, 'FIS-001-B', 'baik', 'tersedia', '2026-01-15'),
(2, 'FIS-002-A', 'baik', 'tersedia', '2026-01-15'),
(2, 'FIS-002-B', 'baik', 'tersedia', '2026-01-15'),
(3, 'FIS-003-A', 'baik', 'dipinjam', '2026-02-10'),
(4, 'FIS-004-A', 'baik', 'tersedia', '2026-02-20'),
(5, 'FIS-005-A', 'baik', 'tersedia', '2026-01-20'),
(6, 'FIS-006-A', 'baik', 'dipinjam', '2026-02-10'),
(7, 'FIS-007-A', 'baik', 'tersedia', '2026-03-12'),
(8, 'FIS-008-A', 'baik', 'dipinjam', '2026-03-05'),
(9, 'FIS-009-A', 'rusak_ringan', 'tersedia', '2026-03-18'),
(10, 'FIS-010-A', 'baik', 'dipinjam', '2026-04-01'),
(11, 'FIS-011-A', 'baik', 'tersedia', '2026-04-22'),
(12, 'FIS-012-A', 'baik', 'tersedia', '2026-04-10'),
(13, 'FIS-013-A', 'rusak_berat', 'rusak', '2026-04-07'),
(14, 'FIS-014-A', 'baik', 'tersedia', '2026-04-15');

INSERT INTO file_digital (id_buku, format_file, ukuran_mb, url_file) VALUES
(1, 'PDF', 2.50, '/storage/digital/ayah.pdf'),
(1, 'EPUB', 1.20, '/storage/digital/ayah.epub'),
(2, 'PDF', 3.10, '/storage/digital/negeri-5-menara.pdf'),
(3, 'PDF', 3.90, '/storage/digital/filosofi-teras.pdf'),
(3, 'EPUB', 2.00, '/storage/digital/filosofi-teras.epub'),
(7, 'PDF', 4.50, '/storage/digital/sql-pemula.pdf'),
(7, 'EPUB', 1.80, '/storage/digital/sql-pemula.epub'),
(9, 'PDF', 5.20, '/storage/digital/atomic-habits.pdf'),
(9, 'EPUB', 2.10, '/storage/digital/atomic-habits.epub'),
(9, 'MOBI', 2.50, '/storage/digital/atomic-habits.mobi'),
(14, 'PDF', 6.00, '/storage/digital/cant-hurt-me.pdf'),
(14, 'EPUB', 3.20, '/storage/digital/cant-hurt-me.epub'),
(15, 'PDF', 8.50, '/storage/digital/mastering-mysql8.pdf'),
(15, 'EPUB', 4.10, '/storage/digital/mastering-mysql8.epub'),
(15, 'MOBI', 4.80, '/storage/digital/mastering-mysql8.mobi');

INSERT INTO peminjaman (id_pengguna, id_fisik, disetujui_oleh, tgl_pinjam, tgl_jatuh_tempo, tgl_kembali, status_peminjaman) VALUES
(3, 1, 2, '2026-01-01', '2026-01-15', NULL, 'terlambat'),
(4, 4, 2, '2026-01-10', '2026-01-24', '2026-01-23', 'dikembalikan'),
(3, 4, 1, '2026-02-12', '2026-02-26', NULL, 'dipinjam'),
(5, 1, 2, '2026-02-15', '2026-03-01', NULL, 'terlambat'),
(4, 5, 1, '2026-03-01', '2026-03-15', '2026-03-20', 'dikembalikan'),
(7, 3, 2, '2026-03-10', '2026-03-24', '2026-03-24', 'dikembalikan'),
(8, 6, 6, '2026-03-15', '2026-03-29', NULL, 'dipinjam'),
(3, 7, 2, '2026-04-16', '2026-04-30', '2026-04-28', 'dikembalikan'),
(10, 8, 6, '2026-04-18', '2026-05-02', NULL, 'dipinjam'),
(11, 10, 2, '2026-04-20', '2026-05-04', NULL, 'dipinjam'),
(3, 2, 6, '2026-05-02', '2026-05-16', NULL, 'terlambat'),
(7, 2, 2, '2026-05-05', '2026-05-19', '2026-05-10', 'dikembalikan'),
(8, 9, 6, '2026-05-12', '2026-05-26', NULL, 'dipinjam'),
(4, 5, 2, '2026-05-15', '2026-05-29', '2026-06-03', 'dikembalikan'),
(10, 1, 6, '2026-05-20', '2026-06-03', NULL, 'dipinjam');

INSERT INTO akses_digital (id_pengguna, id_file, tgl_akses, durasi_menit) VALUES
(3, 1, '2026-01-02 09:00:00', 45),
(4, 3, '2026-01-11 14:30:00', 90),
(5, 4, '2026-02-16 10:15:00', 30),
(3, 2, '2026-02-17 11:00:00', 60),
(4, 5, '2026-03-02 08:45:00', 120),
(7, 6, '2026-03-11 10:00:00', 50),
(8, 7, '2026-03-16 11:30:00', 75),
(3, 8, '2026-04-17 13:00:00', 40),
(10, 9, '2026-04-19 15:45:00', 110),
(11, 10, '2026-04-21 09:15:00', 25),
(3, 11, '2026-05-03 16:20:00', 95),
(4, 12, '2026-05-06 14:00:00', 15),
(10, 13, '2026-05-13 19:10:00', 120),
(7, 14, '2026-05-16 08:00:00', 65),
(8, 15, '2026-05-21 21:00:00', 80);

INSERT INTO denda (id_peminjaman, dicatat_oleh, jumlah_denda, status_bayar, tgl_denda, tgl_bayar) VALUES
(1, 1, 5000.00, 'belum_bayar', '2026-01-16', NULL),
(2, 2, 0.00, 'sudah_bayar', '2026-01-24', '2026-01-24'),
(3, 1, 0.00, 'sudah_bayar', '2026-02-26', '2026-02-26'),
(4, 2, 7000.00, 'belum_bayar', '2026-03-02', NULL),
(5, 1, 2000.00, 'sudah_bayar', '2026-03-16', '2026-03-21'),
(6, 2, 0.00, 'sudah_bayar', '2026-03-24', '2026-03-24'),
(7, 6, 0.00, 'sudah_bayar', '2026-03-29', '2026-03-29'),
(8, 2, 0.00, 'sudah_bayar', '2026-04-28', '2026-04-28'),
(9, 6, 0.00, 'sudah_bayar', '2026-05-02', '2026-05-02'),
(10, 2, 0.00, 'sudah_bayar', '2026-05-04', '2026-05-04'),
(11, 2, 12000.00, 'belum_bayar', '2026-05-17', NULL),
(12, 2, 0.00, 'sudah_bayar', '2026-05-10', '2026-05-10'),
(13, 6, 0.00, 'sudah_bayar', '2026-05-26', '2026-05-26'),
(14, 2, 4000.00, 'sudah_bayar', '2026-05-30', '2026-06-04'),
(15, 6, 0.00, 'sudah_bayar', '2026-06-03', '2026-06-03');