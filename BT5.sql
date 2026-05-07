-- Dọn dẹp bảng cũ nếu đã tồn tại để tránh xung đột
DROP TABLE IF EXISTS Courses;

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(15, 2) NOT NULL
);

-- Chèn dữ liệu mẫu để tính toán
INSERT INTO Courses (title, price) VALUES 
('SQL Basic', 400000), 
('Java Core', 600000), 
('React JS', 800000), 
('Web Design', 200000);

SELECT 
    title, 
    price,
    -- Scalar Subquery tính giá trung bình toàn sàn và thực hiện phép trừ
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM 
    Courses;