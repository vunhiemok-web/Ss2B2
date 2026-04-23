-- Vấn đề đoạn code là:
-- Email chưa có ràng buộc không được null và unique (Không để rỗng và không trùng)(thiếu NOT NULL và UNIQUE)
-- Age chưa ràng buộc phải số nguyên dương và số tuổi quá lớn(<= 122 tuổi)(Thiếu check)
-- FullName chưa có ràng buộc không trống(Thiếu NOT NULL
DROP TABLE CUSTOMERS;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100), -- Allows NULL
    Age INT -- No control over negative values
);
-- Sửa lại
ALTER TABLE CUSTOMERS
MODIFY FullName VARCHAR(100) NOT NULL UNIQUE;

ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

 ALTER TABLE CUSTOMERS
ADD CONSTRAINT CHK_Age CHECK (Age > 0 AND Age <= 122);