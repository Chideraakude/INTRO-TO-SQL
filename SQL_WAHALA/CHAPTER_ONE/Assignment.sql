CREATE DATABASE ecommerce_project;

USE ecommerce_project;

CREATE TABLE myuser(
	id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE
    
);
CREATE TABLE products(
	productId SERIAL PRIMARY KEY,
    productName VARCHAR(100),
    quantity VARCHAR(100) UNIQUE
    
);
CREATE TABLE orders(
	orderId SERIAL PRIMARY KEY,
    orderName VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    

 
	FOREIGN KEY (productId) REFERENCES products(id),
	FOREIGN KEY (userId) REFERENCES users(id)
);
