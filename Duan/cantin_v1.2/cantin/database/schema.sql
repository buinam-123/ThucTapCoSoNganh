-- =====================================================================
--  CSDL CĂN TIN - MySQL 8 (viết tay, không dùng ORM để sinh bảng)
--  Chạy:  mysql -u root -p --default-character-set=utf8mb4 < database/schema.sql
--  CẢNH BÁO: script xóa & tạo lại toàn bộ bảng.
-- =====================================================================
CREATE DATABASE IF NOT EXISTS cantin DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cantin;
SET NAMES utf8mb4;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS password_otps, contacts, news, jobs, order_items, orders, cart_items, dishes, categories, users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE users (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  full_name     VARCHAR(100) NOT NULL,
  email         VARCHAR(100) NOT NULL UNIQUE,
  phone         VARCHAR(15)  NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  address       VARCHAR(255) NOT NULL DEFAULT '',
  role          VARCHAR(10)  NOT NULL DEFAULT 'CUSTOMER',   -- CUSTOMER | ADMIN | OWNER
  status        VARCHAR(10)  NOT NULL DEFAULT 'ACTIVE',     -- ACTIVE | LOCKED
  created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categories (
  id   INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE dishes (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(150) NOT NULL,
  category_id INT NOT NULL,
  image       VARCHAR(255) NULL,
  price       BIGINT NOT NULL,
  description TEXT NULL,
  selling     TINYINT(1) NOT NULL DEFAULT 1,
  stock       INT NOT NULL DEFAULT 0,
  rating      DECIMAL(2,1) NOT NULL DEFAULT 0,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_dish_cat FOREIGN KEY (category_id) REFERENCES categories(id),
  CONSTRAINT ck_dish_stock CHECK (stock >= 0)
) ENGINE=InnoDB;

CREATE TABLE cart_items (
  user_id  INT NOT NULL,
  dish_id  INT NOT NULL,
  quantity INT NOT NULL,
  added_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, dish_id),
  CONSTRAINT fk_cart_user FOREIGN KEY (user_id) REFERENCES users(id)  ON DELETE CASCADE,
  CONSTRAINT fk_cart_dish FOREIGN KEY (dish_id) REFERENCES dishes(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE orders (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  user_id        INT NOT NULL,
  receive_type   VARCHAR(20)  NOT NULL,                 -- Tại quầy | Giao tận nơi
  receiver_name  VARCHAR(100) NOT NULL,
  receiver_phone VARCHAR(15)  NOT NULL,
  address        VARCHAR(255) NOT NULL DEFAULT '',
  shipping_fee   BIGINT NOT NULL DEFAULT 0,
  payment_method VARCHAR(20) NOT NULL,                  -- Tiền mặt | Chuyển khoản | Ví điện tử
  payment_status VARCHAR(20) NOT NULL DEFAULT 'Chưa thanh toán',
  status         VARCHAR(20) NOT NULL DEFAULT 'Chờ xử lý',
  total          BIGINT NOT NULL,
  created_at     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB;

CREATE TABLE order_items (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  order_id   INT NOT NULL,
  dish_id    INT NULL,                                  -- NULL nếu món bị xóa sau này
  dish_name  VARCHAR(150) NOT NULL,                     -- lưu snapshot tên & giá tại thời điểm đặt
  unit_price BIGINT NOT NULL,
  quantity   INT NOT NULL,
  CONSTRAINT fk_oi_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  CONSTRAINT fk_oi_dish  FOREIGN KEY (dish_id)  REFERENCES dishes(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE jobs (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  position     VARCHAR(150) NOT NULL,
  description  TEXT NOT NULL,
  requirements TEXT NOT NULL,
  salary       BIGINT NOT NULL,
  quantity     INT NOT NULL,
  deadline     DATE NOT NULL,
  contact      VARCHAR(255) NOT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE news (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  title     VARCHAR(200) NOT NULL,
  content   TEXT NOT NULL,
  image     VARCHAR(255) NULL,
  posted_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  author_id INT NULL,
  CONSTRAINT fk_news_user FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE contacts (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  user_id     INT NULL,
  full_name   VARCHAR(100) NOT NULL,
  email       VARCHAR(100) NOT NULL,
  phone       VARCHAR(15) NULL,
  subject     VARCHAR(200) NOT NULL,
  message     VARCHAR(1000) NOT NULL,
  status      VARCHAR(15) NOT NULL DEFAULT 'Chưa đọc',  -- Chưa đọc | Đã đọc | Đã phản hồi
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reply       TEXT NULL,
  replied_by  INT NULL,
  replied_at  DATETIME NULL,
  CONSTRAINT fk_ct_user    FOREIGN KEY (user_id)    REFERENCES users(id) ON DELETE SET NULL,
  CONSTRAINT fk_ct_replier FOREIGN KEY (replied_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE password_otps (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  user_id    INT NOT NULL,
  code       CHAR(6) NOT NULL,
  expires_at DATETIME NOT NULL,
  used       TINYINT(1) NOT NULL DEFAULT 0,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_otp_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ===================== DỮ LIỆU MẪU =====================
-- admin@cantin.vn / admin123   |   khach@cantin.vn / 123456   (mật khẩu băm PBKDF2)
INSERT INTO users(full_name,email,phone,password_hash,address,role) VALUES
 ('Quản trị viên','admin@cantin.vn','0900000001','65536:TGgrJyQ/eak6cGeVFPoAfQ==:9fxCCpGULJc7nwGVMGRLtTfBvoW6dhAbXLCUd9uoT2I=','Căn tin trường','ADMIN'),
 ('Nguyễn Văn A','khach@cantin.vn','0900000002','65536:Aq3vAMnu/0rkyt7YfpjJ8g==:HtoC72IiOy1fDam/JJk5RheUC1diX6WxvbKN1DKucMU=','12 Cầu Diễn, Hà Nội','CUSTOMER');

INSERT INTO categories(name) VALUES ('Món chính'),('Đồ ăn nhẹ'),('Đồ uống'),('Tráng miệng');

INSERT INTO dishes(name,category_id,price,description,selling,stock,rating) VALUES
 ('Cơm gà xối mỡ',1,35000,'Cơm gà giòn da, ăn kèm dưa leo và nước mắm chua ngọt.',1,50,4.6),
 ('Bún chả Hà Nội',1,40000,'Bún chả nướng than hoa, nước chấm đậm vị, rau sống tươi.',1,40,4.8),
 ('Phở bò tái',1,45000,'Nước dùng hầm xương 12 tiếng, thịt bò tái mềm.',1,30,4.7),
 ('Mì xào hải sản',1,42000,'Mì xào giòn với tôm, mực và rau củ.',1,25,4.2),
 ('Cơm rang dưa bò',1,38000,'Cơm rang dưa cải cùng thịt bò xào.',1,0,4.0),
 ('Bánh mì trứng',2,20000,'Bánh mì nóng giòn, trứng ốp la, pate và rau.',1,60,4.3),
 ('Khoai tây chiên',2,25000,'Khoai tây chiên giòn, kèm sốt cà chua.',1,45,4.1),
 ('Trà đào cam sả',3,28000,'Trà đào thanh mát với cam và sả.',1,70,4.9),
 ('Cà phê sữa đá',3,22000,'Cà phê phin đậm đà pha sữa đặc.',1,80,4.7),
 ('Nước cam ép',3,25000,'Cam vắt tươi, không đường.',1,35,4.4),
 ('Chè khúc bạch',4,30000,'Khúc bạch mát lạnh, nhãn và hạnh nhân.',1,20,4.5),
 ('Bánh flan caramel',4,18000,'Flan mềm mịn phủ caramel.',0,15,4.0);

INSERT INTO news(title,content,image,posted_at,author_id) VALUES
 ('Ra mắt thực đơn mùa thu','Từ tuần này căn tin bổ sung 5 món mới: bún chả, phở bò tái, trà đào cam sả...\nMời các bạn đến thưởng thức.',NULL,NOW(),1),
 ('Khuyến mãi tuần lễ khai giảng','Giảm 10% cho mọi đơn đặt online trong tuần khai giảng. Áp dụng khi nhận tại quầy.',NULL,NOW() - INTERVAL 1 DAY,1),
 ('Thông báo giờ mở cửa','Căn tin mở cửa từ 6h30 đến 19h00 các ngày trong tuần, nghỉ Chủ nhật.',NULL,NOW() - INTERVAL 3 DAY,1);

INSERT INTO jobs(position,description,requirements,salary,quantity,deadline,contact) VALUES
 ('Nhân viên phục vụ','Phục vụ khách, dọn bàn, hỗ trợ giao đơn trong khuôn viên trường.','Nhanh nhẹn, trung thực, làm được ca sáng hoặc chiều.',5000000,3,DATE_ADD(CURDATE(), INTERVAL 30 DAY),'Gọi 0900000001 gặp chị Lan'),
 ('Phụ bếp','Sơ chế nguyên liệu, hỗ trợ đầu bếp chính trong giờ cao điểm.','Có sức khỏe tốt, ưu tiên đã có kinh nghiệm.',7000000,2,DATE_ADD(CURDATE(), INTERVAL 20 DAY),'Email tuyendung@cantin.vn');
