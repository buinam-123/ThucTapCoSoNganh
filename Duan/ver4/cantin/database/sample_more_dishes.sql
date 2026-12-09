-- Thêm món mẫu để trang chủ đầy đặn hơn. KHÔNG xóa dữ liệu cũ, chạy được nhiều lần (mỗi lần sẽ thêm tiếp).
-- Chạy: mysql -u root -p --default-character-set=utf8mb4 < database/sample_more_dishes.sql
USE cantin;
SET NAMES utf8mb4;

INSERT INTO dishes(name,category_id,price,description,selling,stock,rating) VALUES
 ('Cơm sườn nướng',1,40000,'Sườn heo nướng mật ong, cơm nóng, đồ chua và nước mắm pha.',1,40,4.6),
 ('Bún bò Huế',1,45000,'Nước dùng đậm vị sả ớt, giò heo, bò viên và rau sống.',1,30,4.7),
 ('Mì Quảng gà',1,42000,'Mì Quảng sợi vàng, nước dùng sệt, gà xé, đậu phộng và bánh tráng.',1,25,4.4),
 ('Cơm tấm bì chả',1,38000,'Cơm tấm sườn bì chả trứng, mỡ hành thơm.',1,35,4.5),
 ('Bánh cuốn nóng',1,35000,'Bánh cuốn nhân thịt, chả lụa và hành phi, chấm nước mắm chua ngọt.',1,28,4.2),
 ('Xúc xích nướng',2,15000,'Xúc xích nướng nóng, ăn kèm tương ớt.',1,60,4.0),
 ('Gỏi cuốn tôm thịt',2,25000,'Gỏi cuốn tươi với tôm, thịt luộc, bún và rau thơm.',1,40,4.5),
 ('Bánh tráng trộn',2,20000,'Bánh tráng trộn hành phi, khô bò, trứng cút, sa tế.',1,50,4.3),
 ('Xôi xéo',2,18000,'Xôi nếp dẻo, đậu xanh, hành phi và mỡ gà.',1,45,4.1),
 ('Trà sữa trân châu',3,30000,'Trà sữa đậm vị, trân châu đen dai mềm.',1,70,4.8),
 ('Sinh tố bơ',3,32000,'Bơ sáp xay mịn cùng sữa đặc, béo mát.',1,30,4.6),
 ('Nước chanh tươi',3,15000,'Chanh tươi vắt, ít đường, uống mát lạnh.',1,80,4.2),
 ('Trà tắc',3,18000,'Trà thanh mát với tắc tươi.',1,75,4.0),
 ('Sữa chua nếp cẩm',4,22000,'Sữa chua mịn kết hợp nếp cẩm dẻo thơm.',1,35,4.6),
 ('Rau câu dừa',4,15000,'Rau câu nước cốt dừa mát lạnh.',1,40,4.1),
 ('Kem dừa',4,28000,'Kem dừa béo thơm, ăn kèm dừa nạo và đậu phộng.',1,25,4.4);
