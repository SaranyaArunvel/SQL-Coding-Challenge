-- To Create Ecommerce_DB
CREATE DATABASE Ecommerce_DB;
-- To Create Product Table
Use Ecommerce_DB;
CREATE TABLE Products(
Product_ID INT Primary Key,
Product_Name VARCHAR(100),
Price DECIMAL(10,2)
);
-- To Insert into products detail
INSERT INTO Products(Product_ID,Product_Name,Price) 
VALUES
(1,'Laptop', 55000),
(2,'Smartphone', 25000),
(3,'Headphones', 2000),
(4,'Keyboard', 1200),
(5,'Smartwatch', 4500);
-- To create Sales Table
CREATE TABLE Sales(
Sale_id INT AUTO_INCREMENT PRIMARY KEY,
Product_ID INT,
Quantity INT,
Amount DECIMAL(10,2),
FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);
-- To insert into sales detail
INSERT INTO Sales(Product_Id,Quantity,Amount) 
VALUES
(1, 1, 55000),
(2, 2, 50000),
(3, 5, 10000),
(4, 3, 3600),
(5, 2, 9000);
Select * from Products;
Select * from Sales;
-- using ORDER BY and LIMIT to display the top 3 most expensive products:
SELECT Product_Name, Price FROM Products 
ORDER BY Price DESC
LIMIT 3;
-- using aggregate functions (COUNT, SUM, AVG, MAX, MIN) on the Sales table
SELECT COUNT(*) AS Total_Sales FROM Sales; 
SELECT SUM(Amount) AS Total_Revenue FROM Sales;
SELECT AVG(Amount) AS average_sale FROM Sales;
SELECT MAX(Amount) AS highest_sale FROM Sales;
SELECT MIN(Amount) AS lowest_sale FROM Sales;
-- To Find products whose total sales amount is greater than ₹100:
SELECT P.Product_Name, SUM(S.Amount) AS Total_Sales_Amount
FROM Products P
JOIN Sales S ON P.Product_ID = S.Product_ID
GROUP BY P.Product_ID, P.Product_Name
HAVING SUM(S.Amount) > 100;
-- To rank products from highest to lowest price:
SELECT Product_Name,Price,
RANK() OVER (ORDER BY Price DESC) AS Price_rank
FROM Products;


