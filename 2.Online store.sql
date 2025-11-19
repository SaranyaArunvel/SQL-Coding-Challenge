--  To Create Store_db
Create Database Store_db;
--  To Create table Book_store
use Store_db;
Create Table Book_store(
Books_ID int Primary key,
Books_name varchar(100),
Book_Cost int
);
Create Table Orders(
Books_ID int,
Order_ID VARCHAR(10) Primary Key,
Order_Date Date,
Delivered_Address VARCHAR(200),
Foreign key(Books_ID) references Book_store(Books_ID)
);
--to add isbn to Book_store table
Alter Table Book_store add Author Varchar(50);
Alter Table Book_store add ISBN Varchar(20) Unique;
Insert into Book_store(Books_ID,Books_name,Book_Cost,ISBN,Author)
Values
(1,'Atomic Habits', 450, 'ISBN001','James Clear'),
(2,'The Alchemist', 300, 'ISBN002','Paulo Coelho'),
(3,'Rich Dad Poor Dad', 350, 'ISBN003','Robert Kiyosaki'),
(4,'Ikigai', 280, 'ISBN004','Hector Garcia'),
(5,'Deep Work', 500, 'ISBN005','Cal Newport');
Update Book_store
Set Book_Cost = Book_Cost*2
Where Book_Cost < 400
AND Books_ID > 0;
SELECT * FROM store_db.book_store;



