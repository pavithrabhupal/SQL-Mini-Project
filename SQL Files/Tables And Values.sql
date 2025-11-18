
-------------------------------------------------------------------------------Creating Tables

--Products Table
CREATE TABLE Products(
    Product_ID NUMBER PRIMARY KEY,
    Product_Name VARCHAR2(30),
    Price NUMBER (10,2) CHECK(Price > 0),
    Stock NUMBER DEFAULT 0
);

--Customers Table
CREATE TABLE Customers(
    Customer_ID NUMBER PRIMARY KEY,
    Full_Name VARCHAR2(25) NOT NULL,
    Email VARCHAR2(30) UNIQUE,
    Phone VARCHAR2(20),
    
    CONSTRAINT chk_email
        CHECK (Email LIKE '%_@_%._%')
);

--Orders Table
CREATE TABLE Orders (
    Order_ID NUMBER PRIMARY KEY,
    Customer_ID NUMBER NOT NULL,
    Order_date TIMESTAMP DEFAULT SYSTIMESTAMP,
    Order_amount NUMBER(12,2) DEFAULT 0 CHECK (Order_amount > 0),
    CONSTRAINT fk_orders_customer FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID) ON DELETE CASCADE
);

--Order Items Table
CREATE TABLE Order_Items (
    Order_Item_ID NUMBER PRIMARY KEY,
    Order_ID NUMBER NOT NULL,
    Product_ID NUMBER NOT NULL,
    Quantity NUMBER NOT NULL CHECK (Quantity > 0),
    CONSTRAINT fk_order FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID) ON DELETE CASCADE,
    CONSTRAINT fk_prod FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);


--Payments Table
CREATE TABLE Payments (
    Payment_ID NUMBER PRIMARY KEY,
    Order_ID NUMBER NOT NULL,
    Payment_Date TIMESTAMP DEFAULT SYSTIMESTAMP,
    Amount NUMBER(12,2) NOT NULL CHECK (Amount > 0),
    Payment_Method VARCHAR2(30) DEFAULT 'UPI' CHECK (Payment_Method IN ('CARD', 'CASH', 'UPI', 'NETBANKING')),
    CONSTRAINT fk_payments_order FOREIGN KEY (Order_ID) REFERENCES Orders(Order_ID)
);


---------------------------------------------------------------------------------Inserting Values

--Products Values
INSERT INTO Products VALUES(1001, 'Laptops', 75000, 40);
INSERT INTO Products VALUES(1002, 'Wireless Mouse', 850, 25);
INSERT INTO Products VALUES(1003, 'Gaming Keyboard', 12000, 15);
INSERT INTO Products VALUES(1004, 'Smartphone', 25000, 45);
INSERT INTO Products VALUES(1005, 'Headphones', 2500, 35);

--Customers Values
INSERT INTO Customers VALUES(101, 'Alice Rossi', 'ali.rossie@gmail.com', '+1 202-555-014');
INSERT INTO Customers VALUES(102, 'Liam Smith', 'liam.smith@gmail.com', '+44 555-908-3214');
INSERT INTO Customers VALUES(103, 'Emma Jhonson', 'emma.jhonson@gmail.com', '+34 567-890-4567');
INSERT INTO Customers VALUES(104, 'Sofia Garcia', 'sofia.garcia@gmail.com', '+1 234-543-9870');
INSERT INTO Customers VALUES(105, 'Noah Muller', 'noah.muller@gmail.com', '+44 765-854-3451');

--Orders Values
INSERT INTO Orders VALUES (2001, 101,TO_TIMESTAMP('2025-10-09 10:35:00','YYYY-MM-DD HH24:MI:SS'), 75000);
INSERT INTO Orders VALUES (2002, 102,TO_TIMESTAMP('2025-02-11 11:21:50','YYYY-MM-DD HH24:MI:SS'), 850);
INSERT INTO Orders VALUES (2003, 103,TO_TIMESTAMP('2025-08-19 09:25:34','YYYY-MM-DD HH24:MI:SS'), 10000);
INSERT INTO Orders VALUES (2004, 104,TO_TIMESTAMP('2025-05-31 07:35:53','YYYY-MM-DD HH24:MI:SS'), 25000);
INSERT INTO Orders VALUES (2005, 105,TO_TIMESTAMP('2025-06-28 12:55:00','YYYY-MM-DD HH24:MI:SS'), 2500);

--Order Items Values
INSERT INTO Order_Items VALUES (3001, 2001, 1001, 1); 
INSERT INTO Order_Items VALUES (3002, 2002, 1002, 1); 
INSERT INTO Order_Items VALUES (3003, 2003, 1003, 1);
INSERT INTO Order_Items VALUES (3004, 2004, 1004, 1); 
INSERT INTO Order_Items VALUES (3005, 2005, 1005, 1); 

--Payment values
INSERT INTO Payments VALUES (4001, 2001,SYSTIMESTAMP, 75000, 'UPI');
INSERT INTO Payments VALUES (4002, 2002,SYSTIMESTAMP, 850,'CASH');
INSERT INTO Payments VALUES (4003, 2003,SYSTIMESTAMP, 10000, 'CARD');
INSERT INTO Payments VALUES (4004, 2004,SYSTIMESTAMP, 25000, 'NETBANKING');
INSERT INTO Payments VALUES (4005, 2005,SYSTIMESTAMP, 2500,'UPI');

------Creating Sequence for Order_ID
CREATE SEQUENCE seq_order_id
START WITH 2006
INCREMENT BY 1
NOCACHE;

--Creating Sequence for Order_Item_ID
CREATE SEQUENCE seq_order_item_id
START WITH 3006
INCREMENT BY 1
NOCACHE;
