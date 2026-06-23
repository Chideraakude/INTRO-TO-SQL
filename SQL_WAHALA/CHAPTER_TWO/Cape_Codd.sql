
CREATE DATABASE Cape_Codd;

USE Cape_Codd;

CREATE TABLE WAREHOUSE (
    WarehouseID INT PRIMARY KEY,
    WarehouseCity VARCHAR(30) NOT NULL,
    WarehouseState CHAR(2) NOT NULL,
    Manager VARCHAR(35),
    SquareFeet INT
);


CREATE TABLE SKU_DATA (
    SKU INT PRIMARY KEY,
    SKU_Description VARCHAR(35),
    Department VARCHAR(30),
    Buyer VARCHAR(35)
);


CREATE TABLE INVENTORY (
    WarehouseID INT,
    SKU INT,
    SKU_Description VARCHAR(35) NOT NULL,
    QuantityOnHand INT,
    QuantityOnOrder INT,
    PRIMARY KEY (WarehouseID, SKU),
    FOREIGN KEY (WarehouseID) REFERENCES WAREHOUSE(WarehouseID),
    FOREIGN KEY (SKU) REFERENCES SKU_DATA(SKU)
);

