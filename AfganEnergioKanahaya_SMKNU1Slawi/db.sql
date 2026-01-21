CREATE DATABASE IF NOT EXISTS portal_tegal_lks;
USE portal_tegal_lks;

DROP TABLE IF EXISTS destination_images;
DROP TABLE IF EXISTS destinations;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'admin',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  slug VARCHAR(120) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE destinations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_id INT NOT NULL,
  name VARCHAR(150) NOT NULL,
  slug VARCHAR(180) NOT NULL UNIQUE,
  location VARCHAR(120) NOT NULL,
  short_desc VARCHAR(255) NOT NULL,
  content TEXT NOT NULL,
  thumbnail VARCHAR(255) DEFAULT NULL,
  is_featured TINYINT(1) NOT NULL DEFAULT 0,
  views INT NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_dest_category FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE destination_images (
  id INT AUTO_INCREMENT PRIMARY KEY,
  destination_id INT NOT NULL,
  file_name VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_image_destination FOREIGN KEY (destination_id) REFERENCES destinations(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO users (id, username, password_hash, role, created_at) VALUES
(1, 'admin', '$2y$10$9OMxmkNWPlcMrxau6nDnNO08xBQKKD.tc5Lmzds0BOFvz1bSrMH/u', 'admin', NOW());

INSERT INTO categories (id, name, slug) VALUES
(1, 'Wisata Alam', 'wisata-alam'),
(2, 'Budaya', 'budaya'),
(3, 'Kuliner', 'kuliner'),
(4, 'Event', 'event');

INSERT INTO destinations (id, category_id, name, slug, location, short_desc, content, thumbnail, is_featured, views, created_at) VALUES
(1, 1, 'Guci Hot Spring', 'guci-hot-spring', 'Bumijawa', 'Pemandian air panas di kaki gunung slamet.', 'Guci adalah pemandian air panas yang sudah ada sejak dulu di kaki gunung slamet, dengan view yang indah dan berbagai wisata di dalamnya.', 'guci-hot-spring.jpg', 1, 245, NOW()),
(2, 1, 'Waduk Cacaban', 'waduk-cacaban', 'Kedungbanteng', 'Danau buatan dengan pemandangan bukit-bukit yang indah.', 'Waduk Cacaba sering digunakan untuk rekreasi keluarga dan tempat wisata bagi para penikmat danau atau waduk.', 'waduk-cacaban.jpg', 1, 180, NOW()),
(3, 1, 'Pantai Alam Indah', 'pantai-alam-indah', 'Tegal Barat', 'Pantai tepi kota.', 'Pantai Alam Indah menjadi destinasi yang baik untuk rekreasi pantai di tegal.', 'pantai-alam-indah.jpg', 0, 130, NOW()),
(4, 2, 'Batik Tegalan', 'batik-tegalan', 'Tegal Kota', 'Motif batik khas tegal.', 'Batik tegalan dikerjakan oleh para pengrajin yang sudah ahli di bidangnya.', 'batik-2.jpg', 1, 210, NOW()),
(5, 3, 'Teh Poci', 'teh-poci', 'Tegal Kota', 'Tradisi minum teh wangi dengan poci dari tanah liat.', 'Teh Poci menjadi ikon kuliner di tegal dengan rasa teh yang dinikmati dan dipadukan dengan gula batu.', 'teh-poci.jpg', 1, 300, NOW()),
(6, 3, 'Tahu Aci', 'tahu-aci', 'Slawi', 'Camilan tahu berisi aci yang enak.', 'Tahu Aci banyak ditemui di Slawi dengan tahu yang di pasangkan dengan aci khasnya.', 'tahu-aci.png', 0, 155, NOW()),
(7, 4, 'Festival Teh Poci', 'festival-teh-poci', 'Tegal Kota', 'Event perayaan tahunan dengan cara meminum teh.', 'Festival teh poci menawarkan demo penyeduhan teh poci dengan diiringi musik tradisionnal.', 'festival-teh-poci.jpg', 1, 75, NOW());


INSERT INTO destination_images (destination_id, file_name, created_at) VALUES
(1, 'guci-hot-spring.jpg', NOW()),
(1, 'waduk-cacaban.jpg', NOW()),
(1, 'pantai-alam-indah.jpg', NOW()),
(5, 'batik-2.jpg', NOW()),
(5, 'batik-3.jpg', NOW()),
(7, 'teh-poci.jpg', NOW()),
(7, 'tahu-aci.png', NOW()),
(7, 'festival-teh-poci.jpg', NOW());
