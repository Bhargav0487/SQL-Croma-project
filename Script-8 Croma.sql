create database croma;
use croma;
show tables;
select * from croma_resource;
select * from manufacturer;
#Questions:

#Select the names of all the products in the inventory.
SELECT Product_Name FROM croma_resource;

#Select the names and the prices of all the products in the inventory.
SELECT Product_Name, Product_Price FROM croma_resource;

#Use an Alias "Name" and print all the product names
SELECT Product_Name AS Name FROM croma_resource ;

#Select the name of the products with a price less than or equal to 8000 Indian Rupees.
SELECT Product_Name FROM croma_resource WHERE Product_Price <= 8000;

#Select all the products with a price between 2000 and 10000 Indian Rupees.
SELECT * FROM croma_resource WHERE Product_Price BETWEEN 2000 AND 10000;

#List the details of all such products whose manufacturer_code is 6.
SELECT * FROM croma_resource WHERE Manufacturer_Code = 6;

#List the details of all such products whose manufacturer_code is 6 as well as their price is greater than 5000.
SELECT * FROM croma_resource WHERE Manufacturer_Code = 6 AND Product_Price > 5000;

#List the details of all such products other than whose manufacturer_code is 6.
SELECT * FROM croma_resource WHERE Manufacturer_Code <> 6;

#Select the name of the products whose name starts with 'M'.
SELECT Product_Name FROM croma_resource WHERE Product_Name LIKE 'M%';

#List the name of products whose name starts with "M" and ends with "D".
SELECT Product_Name FROM croma_resource WHERE Product_Name LIKE 'M%D';

#List the name of products which starts from "M" ends with "D" but also has ONLY 9 characters in between.
SELECT Product_Name FROM croma_resource WHERE Product_Name LIKE 'M_________D';

#Concatenate name of the product with its price in a single column.
SELECT CONCAT(Product_Name, ' - ', Product_Price) AS Product_Details FROM croma_resource;

#Select the name and price in dollars (i.e. the price must be divided by 80.)
SELECT Product_Name, (Product_Price / 80) AS Price_In_Dollars FROM croma_resource;

#Compute the average price of all the products in Indian Rupees.
SELECT AVG(Product_Price) FROM croma_resource;

#Compute the average price of all products with manufacturer code equal to 3.
SELECT AVG(Product_Price) FROM croma_resource WHERE Manufacturer_Code = 3;

#What is the total cost of products where manufacturer_code is 2?
SELECT SUM(Product_Price) FROM croma_resource WHERE Manufacturer_Code = 2;

#Compute the number of products with a price greater than or equal to 5000.
SELECT COUNT(*) FROM croma_resource WHERE Product_Price >= 5000;

#Select the name and price of all products with a price larger than or equal to 5000 Indian Rupees and sort them by price (in descending order), and then by their name (in ascending order).
SELECT Product_Name, Product_Price FROM croma_resource 
WHERE Product_Price >= 5000 ORDER BY Product_Price DESC, Product_Name ASC;

#Select all the data from the inventory, including all the data for each product's manufacturer.
SELECT * FROM croma_resource 
inner JOIN Manufacturer ON croma_resource.Manufacturer_Code = Manufacturer.Manufacturer_Code;

#Select the product name, price, and manufacturer name of all the products.
SELECT croma_resource.Product_Name, croma_resource.Product_Price, Manufacturer.Manufacturer_Name FROM croma_resource
inner JOIN Manufacturer ON croma_resource.Manufacturer_Code = Manufacturer.Manufacturer_Code;

#Select the average price of each manufacturer's products, showing only the manufacturer's code.
SELECT Manufacturer_Code, AVG(Product_Price) FROM croma_resource
GROUP BY Manufacturer_Code;

#Select the average price of each manufacturer's products, showing the manufacturer's name.
SELECT Manufacturer.Manufacturer_Name, AVG(croma_resource.Product_Price) 
FROM croma_resource
inner JOIN Manufacturer ON croma_resource.Manufacturer_Code = Manufacturer.Manufacturer_Code 
GROUP BY Manufacturer.Manufacturer_Name;

#Select the names of manufacturer whose products have an average price greater than or equal to 5000 Indian Rupees.
SELECT Manufacturer.Manufacturer_Name 
FROM croma_resource 
inner JOIN Manufacturer ON croma_resource.Manufacturer_Code = Manufacturer.Manufacturer_Code 
GROUP BY Manufacturer.Manufacturer_Name 
HAVING AVG(croma_resource.Product_Price) >= 5000;

#Select the name and price of the cheapest product.
SELECT Product_Name, Product_Price 
FROM croma_resource
WHERE Product_Price = (SELECT MIN(Product_Price) FROM croma_resource);

#Select the name of each manufacturer along with the name and price of its most expensive product.
SELECT Manufacturer.Manufacturer_Name, croma_resource.Product_Name, croma_resource.Product_Price
FROM croma_resource inner JOIN Manufacturer ON croma_resource.Manufacturer_Code = Manufacturer.Manufacturer_Code
WHERE croma_resource.Product_Price = (
    SELECT MAX(Internal_Inventory.Product_Price) 
    FROM croma_resource AS Internal_Inventory 
    WHERE Internal_Inventory.Manufacturer_Code = croma_resource.Manufacturer_Code);

#Add a new product: Speaker with a price 1000 INR and manufacturer code 10.
INSERT INTO croma_resource (Product_Code, Product_Name, Product_Price, Manufacturer_Code)
VALUES (21, 'Speaker', 1000, 10);

#Update the name of the product "Speakers" to "Wired Speakers".
UPDATE croma_resource SET Product_Name = 'Wired Speakers' WHERE Product_Name = 'Speaker';

#Apply a 10% discount to all products.
UPDATE croma_resource SET Product_Price = Product_Price * 0.90;

#Apply a 10% discount to all products with a price greater than or equal to 5000 Indian Rupees.
UPDATE croma_resource SET Product_Price = Product_Price * 0.90 WHERE Product_Price >= 5000;

#List the name of the products along with their manufacturer name and price and arrange them as per their price.
SELECT croma_resource.Product_Name, Manufacturer.Manufacturer_Name, croma_resource.Product_Price 
FROM croma_resource inner JOIN Manufacturer 
ON croma_resource.Manufacturer_Code = Manufacturer.Manufacturer_Code 
ORDER BY croma_resource.Product_Price;

