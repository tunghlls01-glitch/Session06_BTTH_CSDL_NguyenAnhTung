/*
bảng 
users  lấy tên khách hàng,
bookings lấy total_price, status
hotel lấy star_rating
luồng: Users đến Bookings đến Hotels
- GROUP BY theo những cột nào để đảm bảo 1 khách hàng có thể xuất hiện 2 dòng (1 dòng cho tổng chi tiêu ở KS 4 sao, 1 dòng cho tổng chi tiêu ở KS 5 sao).
Trả lời: em GROUP BY theo các cột user_id, user_ name, star_rating
- Có những đơn hàng được hoàn tiền 1 phần nên total_price bị lưu là số âm (-2.000.000). Bạn xử lý dữ liệu rác này ở WHERE hay HAVING để tối ưu?
Trả lời: để tránh dữ liệu âm em sẽ lọc sớm dùng WHERE, còn having chạy sau group by nếu dùng ở đây rất tốn dữ liệu nó phải chạy lại hết 1 lượt.
*/
CREATE DATABASE session06_btth;
USE session06_btth;
-- Bản vẽ data
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(12,2),
    status VARCHAR(20),

    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_amount
FROM Bookings b
INNER JOIN Users u 
    ON b.user_id = u.user_id
INNER JOIN Hotels h 
    ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY 
    u.user_id, u.user_name, h.star_rating
HAVING 
    SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,
    total_amount DESC;

