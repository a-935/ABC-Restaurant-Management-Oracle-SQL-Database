CREATE TABLE Restaurant_Branch (
    BranchID INT PRIMARY KEY,
    Name VARCHAR(50),
    Location VARCHAR(100),
    ContactInfo VARCHAR(50)
);

CREATE TABLE Ingredient (
    IngredientID INT PRIMARY KEY,
    Name VARCHAR(50),
    QuantityInStock DECIMAL(10, 2),
    UnitOfMeasure VARCHAR(20)
);

CREATE TABLE Menu_Item (
    ItemID INT PRIMARY KEY,
    Name VARCHAR2(50),
    Description VARCHAR2(255),
    Price NUMBER(8, 2),
    Category VARCHAR2(50)
);
CREATE TABLE MenuItem_Ingredients (
    MenuItemID INT,
    IngredientID INT,
    Quantity DECIMAL(10, 2),
    PRIMARY KEY (MenuItemID, IngredientID),
    FOREIGN KEY (MenuItemID) REFERENCES Menu_Item(ItemID),
    FOREIGN KEY (IngredientID) REFERENCES Ingredient(IngredientID)
);


CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR2(100),
    ContactInfo VARCHAR2(100),
    LoyaltyPoints INT
);

CREATE TABLE "Order" (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    OrderType VARCHAR2(20) CHECK (OrderType IN ('dine-in', 'takeaway')),
    TotalAmount NUMBER(10, 2),
    PaymentType VARCHAR2(20) CHECK (PaymentType IN ('cash', 'card', 'online')),
    BranchID INT,
    CustomerID INT,
    FOREIGN KEY (BranchID) REFERENCES Restaurant_Branch(BranchID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount NUMBER(10, 2),
    PaymentDate DATE,
    PaymentMethod VARCHAR2(20) CHECK (PaymentMethod IN ('cash', 'card', 'online')),
    FOREIGN KEY (OrderID) REFERENCES "Order"(OrderID)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR2(100),
    Role VARCHAR2(50),
    ContactInfo VARCHAR2(100),
    BranchID INT,
    FOREIGN KEY (BranchID) REFERENCES Restaurant_Branch(BranchID)
);

CREATE TABLE Schedule (
    ScheduleID INT PRIMARY KEY,
    EmployeeID INT,
    ShiftDate DATE,
    StartTime TIMESTAMP,
    EndTime TIMESTAMP,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);
CREATE TABLE Supplier (
    Supplier_ID INT PRIMARY KEY,
    Name VARCHAR2(100),
    Contact_Info VARCHAR2(100),
    Address VARCHAR2(255)
);

CREATE TABLE Review (
    ReviewID INT PRIMARY KEY,
    CustomerID INT,
    BranchID INT,
    Rating NUMBER,
   " Comment " VARCHAR2(255),
    ReviewDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Restaurant_Branch(BranchID)
);

-- Table: Loyalty_Program
CREATE TABLE Loyalty_Program (
    Loyalty_ID INT PRIMARY KEY,
    Program_Name VARCHAR(50),
    "Description" VARCHAR2(255),
    Discount_Rate DECIMAL(5, 2)
);

-- Table: Order_Item (Junction Table for Order and Menu_Item)
CREATE TABLE Order_Item (
    OrderID INT,
    ItemID INT,
    Quantity INT,
    PRIMARY KEY (OrderID, ItemID),
    FOREIGN KEY (OrderID) REFERENCES "Order"(OrderID),
    FOREIGN KEY (ItemID) REFERENCES Menu_Item(ItemID)
);

CREATE TABLE Inventory (
    InventoryID INT PRIMARY KEY,
    Ingredient VARCHAR(100),
    Quantity DECIMAL(10, 2),
    Unit VARCHAR(10)
);


--

-- Inserting data into Restaurant_Branch
INSERT INTO Restaurant_Branch (BranchID, Name, Location, ContactInfo) VALUES (1, 'Downtown Branch', 'Riyadh', '123456789');
INSERT INTO Restaurant_Branch (BranchID, Name, Location, ContactInfo) VALUES (2, 'Mall Branch', 'Jeddah', '987654321');

-- Inserting data into Ingredient
INSERT INTO Ingredient (IngredientID, Name, QuantityInStock, UnitOfMeasure) VALUES (1, 'Tomato', 100, 'kg');
INSERT INTO Ingredient (IngredientID, Name, QuantityInStock, UnitOfMeasure) VALUES (2, 'Cheese', 50, 'kg');
INSERT INTO Ingredient (IngredientID, Name, QuantityInStock, UnitOfMeasure) VALUES (3, 'meat', 90, 'kg');
INSERT INTO Ingredient (IngredientID, Name, QuantityInStock, UnitOfMeasure) VALUES (4, 'Fish', 70, 'kg');

-- Inserting data into Menu_Item
INSERT INTO Menu_Item (ItemID, Name, Description, Price, Category) VALUES (1, 'Burger', 'Cheesy Burger', 25.50, 'Main Course');
INSERT INTO Menu_Item (ItemID, Name, Description, Price, Category) VALUES (2, 'Pizza', 'Margherita Pizza', 35.00, 'Main Course');

-- Inserting data into Customer
INSERT INTO Customer (CustomerID, Name, ContactInfo, LoyaltyPoints) VALUES (1, 'Alice', 'alice@example.com', 50);
INSERT INTO Customer (CustomerID, Name, ContactInfo, LoyaltyPoints) VALUES (2, 'Bob', 'bob@example.com', 30);

-- loyal insert
INSERT INTO Loyalty_Program (Loyalty_ID, Program_Name, "Description", Discount_Rate) 
VALUES (1, 'Silver Program', 'Basic membership with 5% discount', 5.00);

INSERT INTO Loyalty_Program (Loyalty_ID, Program_Name, "Description", Discount_Rate) 
VALUES (2, 'Gold Program', 'Premium membership with 10% discount', 10.00);

INSERT INTO Loyalty_Program (Loyalty_ID, Program_Name, "Description", Discount_Rate) 
VALUES (3, 'Platinum Program', 'Elite membership with 15% discount', 15.00);

select * from  Loyalty_Program;
---- 8. Review Table
 
INSERT INTO Review (ReviewID, CustomerID, BranchID, Rating, " Comment ", ReviewDate) 
VALUES (1, 1, 1, 5, 'Excellent service and food!', TO_DATE('2024-11-01', 'YYYY-MM-DD'));

INSERT INTO Review (ReviewID, CustomerID, BranchID, Rating, " Comment ", ReviewDate) 
VALUES (2, 2, 1, 4, 'Great pizza, will return!', TO_DATE('2024-11-02', 'YYYY-MM-DD'));


select * from  Review;


-- Inserting data into Order
INSERT INTO "Order" (OrderID, OrderDate, OrderType, TotalAmount, PaymentType, BranchID, CustomerID) VALUES (1, TO_DATE('2023-10-05', 'YYYY-MM-DD'), 'dine-in', 60.50, 'cash', 1, 1);
INSERT INTO "Order" (OrderID, OrderDate, OrderType, TotalAmount, PaymentType, BranchID, CustomerID) VALUES (2, TO_DATE('2023-10-06', 'YYYY-MM-DD'), 'takeaway', 70.00, 'card', 2, 2);

INSERT INTO "Order" (OrderID, OrderDate, OrderType, TotalAmount, PaymentType, BranchID, CustomerID)
VALUES (101, TO_DATE('2024-11-01', 'YYYY-MM-DD'), 'dine-in', 150.50, 'cash', 1, 1);

INSERT INTO "Order" (OrderID, OrderDate, OrderType, TotalAmount, PaymentType, BranchID, CustomerID)
VALUES (102, TO_DATE('2024-11-01', 'YYYY-MM-DD'), 'takeaway', 75.00, 'card', 2, 2);

INSERT INTO "Order" (OrderID, OrderDate, OrderType, TotalAmount, PaymentType, BranchID, CustomerID)
VALUES (103, TO_DATE('2024-11-02', 'YYYY-MM-DD'), 'dine-in', 200.00, 'online', 1, 1);


----------------------------
-- Inserting data into Payment
INSERT INTO Payment (PaymentID, OrderID, Amount, PaymentDate, PaymentMethod) VALUES (1, 1, 60.50, TO_DATE('2023-10-05', 'YYYY-MM-DD'), 'cash');
INSERT INTO Payment (PaymentID, OrderID, Amount, PaymentDate, PaymentMethod) VALUES (2, 2, 70.00, TO_DATE('2023-10-06', 'YYYY-MM-DD'), 'card');
 select  * from payment;

-- Inserting data into Employee
INSERT INTO Employee (EmployeeID, Name, Role, ContactInfo, BranchID) VALUES (1, 'John Doe', 'Chef', 'john@example.com', 1);
INSERT INTO Employee (EmployeeID, Name, Role, ContactInfo, BranchID) VALUES (2, 'Jane Smith', 'Server', 'jane@example.com', 2);

-- Shift table or schedule
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (1, 1, TO_DATE('2024-11-01', 'YYYY-MM-DD'), TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('16:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (2, 1, TO_DATE('2024-11-02', 'YYYY-MM-DD'), TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('16:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (3, 1, TO_DATE('2024-11-03', 'YYYY-MM-DD'), TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('16:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (4, 1, TO_DATE('2024-11-04', 'YYYY-MM-DD'), TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('16:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (5, 1, TO_DATE('2024-11-05', 'YYYY-MM-DD'), TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('16:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (6, 1, TO_DATE('2024-11-06', 'YYYY-MM-DD'), TO_TIMESTAMP('08:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('12:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (7, 2, TO_DATE('2024-11-01', 'YYYY-MM-DD'), TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('20:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (8, 2, TO_DATE('2024-11-02', 'YYYY-MM-DD'), TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('20:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (9, 2, TO_DATE('2024-11-03', 'YYYY-MM-DD'), TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('20:00:00', 'HH24:MI:SS'));
INSERT INTO Schedule (ScheduleID, EmployeeID, ShiftDate, StartTime, EndTime) VALUES (10, 2, TO_DATE('2024-11-04', 'YYYY-MM-DD'), TO_TIMESTAMP('10:00:00', 'HH24:MI:SS'), TO_TIMESTAMP('20:00:00', 'HH24:MI:SS'));
--

-- Example Data Linking Menu Items to Ingredients
INSERT INTO MenuItem_Ingredients (MenuItemID, IngredientID, Quantity) VALUES (1, 1, 2);  -- Burger uses 2 units of Tomato
INSERT INTO MenuItem_Ingredients (MenuItemID, IngredientID, Quantity) VALUES (1, 2, 1);  -- Burger uses 1 unit of Cheese
INSERT INTO MenuItem_Ingredients (MenuItemID, IngredientID, Quantity) VALUES (2, 1, 3);  -- Pizza uses 3 units of Tomato
INSERT INTO MenuItem_Ingredients (MenuItemID, IngredientID, Quantity) VALUES (2, 2, 2);  -- Pizza uses 2 units of Cheese


-- Inserting into Order_Item for OrderID 1 (Dine-in with Burger and Pizza)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (1, 1, 2);  -- 2 Burgers (ItemID 1)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (1, 2, 1);  -- 1 Pizza (ItemID 2)

-- Inserting into Order_Item for OrderID 2 (Takeaway with Pizza and Burger)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (2, 1, 1);  -- 1 Burger (ItemID 1)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (2, 2, 2);  -- 2 Pizzas (ItemID 2)

-- Inserting into Order_Item for OrderID 101 (Dine-in with Burger and Pizza)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (101, 1, 3);  -- 3 Burgers (ItemID 1)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (101, 2, 2);  -- 2 Pizzas (ItemID 2)

-- Inserting into Order_Item for OrderID 102 (Takeaway with Pizza and Burger)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (102, 1, 1);  -- 1 Burger (ItemID 1)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (102, 2, 1);  -- 1 Pizza (ItemID 2)

-- Inserting into Order_Item for OrderID 103 (Dine-in with Burger and Pizza)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (103, 1, 2);  -- 2 Burgers (ItemID 1)
INSERT INTO Order_Item (OrderID, ItemID, Quantity) VALUES (103, 2, 3);  -- 3 Pizzas (I

COMMIT;

-- STEP-6


----
SELECT SUM(TotalAmount) AS TotalSales
FROM "Order"
WHERE OrderDate = TO_DATE('2024-11-01', 'YYYY-MM-DD');

SELECT * 
FROM (
    SELECT oi.ItemID, mi.Name, SUM(oi.Quantity) AS TotalQuantity
    FROM Order_Item oi
    JOIN Menu_Item mi ON oi.ItemID = mi.ItemID
    GROUP BY oi.ItemID, mi.Name
    ORDER BY TotalQuantity DESC
) WHERE ROWNUM <= 5;

--
SELECT s.EmployeeID, e.Name, SUM((CAST(s.EndTime AS DATE) - CAST(s.StartTime AS DATE)) * 24) AS TotalHours
FROM Schedule s
JOIN Employee e ON s.EmployeeID = e.EmployeeID
WHERE EXTRACT(YEAR FROM s.ShiftDate) = 2024
GROUP BY s.EmployeeID, e.Name
HAVING SUM((CAST(s.EndTime AS DATE) - CAST(s.StartTime AS DATE)) * 24) > 40;
-- 
SELECT *
FROM "Order"
WHERE BranchID = 1;

--
SELECT i.Name AS Ingredient, SUM(mi.Quantity * i.QuantityInStock) AS Total_Cost
FROM Ingredient i
JOIN MenuItem_Ingredients mi ON i.IngredientID = mi.IngredientID
WHERE mi.MenuItemID = 2  -- Replace with the correct MenuItemID
GROUP BY i.Name;











