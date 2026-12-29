-- Database SMASH untuk XAMPP (MySQL/MariaDB)
CREATE DATABASE IF NOT EXISTS smash_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE smash_db;

CREATE TABLE IF NOT EXISTS pengguna (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  tinggi_cm SMALLINT,
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS analisis (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pengguna_id INT NOT NULL,
  sumber_video VARCHAR(500),
  level ENUM('Pemula','Menengah','Mahir'),
  skor_rata DECIMAL(3,1),
  kecepatan_smash_kmh DECIMAL(5,1),
  dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (pengguna_id) REFERENCES pengguna(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS hasil_gerakan (
  id INT AUTO_INCREMENT PRIMARY KEY,
  analisis_id INT NOT NULL,
  nama_gerakan VARCHAR(100) NOT NULL,
  skor DECIMAL(3,1),
  catatan TEXT,
  FOREIGN KEY (analisis_id) REFERENCES analisis(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS pertandingan (
  id INT AUTO_INCREMENT PRIMARY KEY,
  tanggal DATE,
  turnamen VARCHAR(200),
  nomor VARCHAR(10),
  babak VARCHAR(50),
  pemain_1 VARCHAR(200),
  pemain_2 VARCHAR(200),
  pemenang VARCHAR(200),
  skor VARCHAR(50),
  sumber VARCHAR(255)
) ENGINE=InnoDB;
