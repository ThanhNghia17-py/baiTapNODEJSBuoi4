CREATE DATABASE food_app;
USE food_app;

--BẢNG NGƯỜI DÙNG--
CREATE TABLE user (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(255),
  email VARCHAR(255),
  password VARCHAR(255)
);
INSERT INTO user (full_name, email, password) VALUES
('Nguyen Van A', 'a@gmail.com', '123456'),
('Nguyen Van B', 'b@gmail.com', '123456'),
('Nguyen Van c', 'c@gmail.com', '123456');

--  BẢNG NHÀ HÀNG
CREATE TABLE restaurant (
  res_id INT AUTO_INCREMENT PRIMARY KEY,
  res_name VARCHAR(255),
  image VARCHAR(255),
  `desc` VARCHAR(500)
);
INSERT INTO restaurant (res_name, image, `desc`) VALUES
('Pizza House', 'pizza.jpg', 'Nhà hàng chuyên pizza Ý'),
('Sushi World', 'sushi.jpg', 'Ẩm thực Nhật Bản chính hiệu'),
('BBQ King', 'bbq.jpg', 'Món nướng kiểu Hàn Quốc');

--  BẢNG LOẠI MÓN ĂN
CREATE TABLE food_type (
  type_id INT AUTO_INCREMENT PRIMARY KEY,
  type_name VARCHAR(255)
);
INSERT INTO food_type (type_name) VALUES
('Pizza'),
('Sushi'),
('BBQ'),
('Drink');

--  BẢNG MÓN ĂN
CREATE TABLE food (
  food_id INT AUTO_INCREMENT PRIMARY KEY,
  food_name VARCHAR(255),
  image VARCHAR(255),
  price FLOAT,
  `desc` VARCHAR(500),
  type_id INT,
  FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);
INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Pizza Hải Sản', 'pizza_seafood.jpg', 180000, 'Pizza hải sản tươi ngon', 1),
('Pizza Phô Mai', 'pizza_cheese.jpg', 150000, 'Pizza phô mai béo ngậy', 1),
('Sushi Cá Hồi', 'sushi_salmon.jpg', 120000, 'Sushi cá hồi tươi sống', 2),
('Sushi Trứng Cuộn', 'sushi_egg.jpg', 90000, 'Sushi trứng cuộn thơm ngon', 2),
('Sườn Nướng BBQ', 'bbq_ribs.jpg', 200000, 'Sườn nướng sốt BBQ đậm vị', 3),
('Coca-Cola', 'coca.jpg', 20000, 'Thức uống có gas mát lạnh', 4);

--  BẢNG MÓN PHỤ
CREATE TABLE sub_food (
  sub_id INT AUTO_INCREMENT PRIMARY KEY,
  sub_name VARCHAR(255),
  sub_price FLOAT,
  food_id INT,
  FOREIGN KEY (food_id) REFERENCES food(food_id)
);
INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Thêm phô mai', 20000, 1),
('Thêm hải sản', 30000, 1),
('Wasabi thêm', 10000, 3),
('Nước chấm đặc biệt', 15000, 5);


--  BẢNG ĐƠN HÀNG
CREATE TABLE `order` (
  user_id INT,
  food_id INT,
  amount INT,
  code VARCHAR(100),
  arr_sub_id VARCHAR(255),
  FOREIGN KEY (user_id) REFERENCES user(user_id),
  FOREIGN KEY (food_id) REFERENCES food(food_id)
);
INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'ORD001', '1,2'),
(2, 3, 1, 'ORD002', '3'),
(3, 5, 1, 'ORD003', '4');

--  BẢNG LIKE NHÀ HÀNG
CREATE TABLE like_res (
  user_id INT,
  res_id INT,
  date_like DATETIME,
  FOREIGN KEY (user_id) REFERENCES user(user_id),
  FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, NOW()),
(2, 2, NOW()),
(3, 3, NOW()),
(1, 3, NOW());

--  BẢNG RATE NHÀ HÀNG
CREATE TABLE rate_res (
  user_id INT,
  res_id INT,
  amount INT,
  date_rate DATETIME,
  FOREIGN KEY (user_id) REFERENCES user(user_id),
  FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);
INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, NOW()),
(2, 2, 4, NOW()),
(3, 3, 5, NOW()),
(1, 3, 3, NOW());

-- TÌM 5 NGƯỜI LIKE NHÀ HÀNG NHIỀU NHẤT
SELECT 
    u.user_id,
    u.full_name,
    u.email,
    COUNT(lr.res_id) AS total_likes
FROM like_res lr
JOIN user u ON lr.user_id = u.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_likes DESC
LIMIT 5;

-- TÌM 2 NHÀ HÀNG CÓ LƯỢT LIKE NHIỀU NHẤT
SELECT 
    r.res_id,
    r.res_name,
    COUNT(lr.user_id) AS total_likes
FROM like_res lr
JOIN restaurant r ON lr.res_id = r.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_likes DESC
LIMIT 2;

-- TÌM NGƯỜI ĐẶT HÀNG NHIỀU NHẤT
SELECT 
    u.user_id,
    u.full_name,
    u.email,
    SUM(o.amount) AS total_items
FROM `order` o
JOIN user u ON o.user_id = u.user_id
GROUP BY u.user_id, u.full_name, u.email
ORDER BY total_items DESC
LIMIT 1;

--TÌM NGƯỜI KHÔNG HOẠT ĐỘNG TRONG HỆ THỐNG
SELECT 
    u.user_id,
    u.full_name,
    u.email
FROM user u
LEFT JOIN `order` o ON u.user_id = o.user_id
LEFT JOIN like_res l ON u.user_id = l.user_id
LEFT JOIN rate_res r ON u.user_id = r.user_id
WHERE 
    o.user_id IS NULL
    AND l.user_id IS NULL
    AND r.user_id IS NULL;