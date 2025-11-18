
--------Placing an order for LAPTOP [QUANTITY: 2]

EXEC place_order(101, 1001, 2);

SELECT * FROM Products;

SELECT * FROM Orders;

SELECT * FROM Order_Items;

--------Placing an order for Wireless Mouse [QUANTITY: 5]

EXEC place_order(105, 1002, 5);

SELECT * FROM Products;

SELECT * FROM Orders;

SELECT * FROM Order_Items;


---------Placing an order for GAMING KEY BOARD [QUANTITY: 4]

EXEC place_order(103, 1003, 16);

SELECT * FROM Products;

SELECT * FROM Orders;

SELECT * FROM Order_Items; ------------------Throws error because the Gaming Laptops are 15 and the requested quantity is 16


-------------------Cancelling Order
EXEC cancel_order(2012)