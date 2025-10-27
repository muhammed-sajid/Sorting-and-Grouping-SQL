CREATE DATABASE SORTING;

USE SORTING;

CREATE TABLE Country_Field(
Id INT PRIMARY KEY,
Country_name VARCHAR(20),
Population INT,
Area INT);

DESC Country_Field;

CREATE TABLE Person_Field(
Id INT PRIMARY KEY,
Fname VARCHAR(30),
Lname VARCHAR(30),
Population INT,
Rating INT,
Country_name VARCHAR(30),
Country_Id INT,
FOREIGN KEY(Country_Id) REFERENCES Country_Field(Id)
);

DESC Person_Field;

INSERT INTO COUNTRY_FIELD VALUES(1, 'USA', 2500000, 9834000);
INSERT INTO COUNTRY_FIELD VALUES(2, 'CANADA', 2000000, 9985000);
INSERT INTO COUNTRY_FIELD VALUES(3, 'UK', 3500000, 243000);
INSERT INTO COUNTRY_FIELD VALUES(4, 'AUSTRALIA', 25600000, 7692000);
INSERT INTO COUNTRY_FIELD VALUES(5, 'INDIA' , 1380000000, 3287000);
INSERT INTO COUNTRY_FIELD VALUES(6, 'BRAZIL', 212000000, 8516000);
INSERT INTO COUNTRY_FIELD VALUES(7, 'France', 670000, 643000);
INSERT INTO COUNTRY_FIELD VALUES(8, 'China', 1441000000, 9597000);
INSERT INTO COUNTRY_FIELD VALUES(9, 'South Africa', 59300000, 1221000);
INSERT INTO COUNTRY_FIELD VALUES(10, 'Germany', 83000000, 357000);

SELECT * FROM COUNTRY_FIELD;

INSERT INTO PERSON_FIELD(Id, Fname, Lname, Population, Rating, Country_Id, Country_name) VALUES(1, 'Jhon', 'smith', 10000, 3.5, 1, 'USA' ),
(2, 'Samual', ' Jhon', 200000, 4.5, 2, 'CANADA' ),
(3,'Aiswarya', 'Lekshmi', 150000,4.7, 5, 'INDIA'),
(4,'Krishna', 'Kumar', 360000, 3.3, 1, 'USA' ),
(5,'Emily', 'clark', 200000,2.5, 3,'UK'),
(6, 'Li', 'Wang', 100000, 4.8, 8, 'China'),
(7,'Alice', 'Johnson', 100000, 3.9, 4, 'AUSTRALIA'),
(8,'Carlos', 'Santos', 50000, 4.3, 6,'BRAZIL'),
(9, 'Peter', 'Brown', 20000, 4.7,3, 'UK'),
(10, 'Jhon','Doe', 100000,3.2,7,'France');

SELECT Id, Fname, Lname, Population, Rating, Country_Id, Country_name FROM Person_Field;

##  Write an SQL query to print the first three characters of Country_name from the Country table
  SELECT LEFT(COUNTRY_NAME, 3 ) AS COUNTRY_NAME FROM COUNTRY_FIELD;

##  Write an SQL query to concatenate first name and last name from Persons table. 
 SELECT CONCAT(FNAME, ' ' ,LNAME) AS FULLNAME FROM PERSON_FIELD;

##  Write an SQL query to count the number of unique country names from Persons table. 
  SELECT COUNT(DISTINCT COUNTRY_NAME) AS COUNTRYS FROM PERSON_FIELD;

##  Write a query to print the maximum population from the Country table.
  SELECT MAX(POPULATION ) FROM COUNTRY_FIELD;
  
##  Write a query to print the minimum population from Persons table. 
  SELECT MIN(POPULATION ) FROM PERSON_FIELD;   
  
##    Insert 2 new rows to the Persons table making the Lname NULL. Then write another query to count Lname from Persons table.
   INSERT INTO PERSON_FIELD(Id, Fname, Lname, Population, Rating, Country_Id, Country_name) VALUES(11, 'Bibin', NULL , 20000, 3.5, 1, 'USA' ),
   (12, 'Elon', NULL , 200000, 4.5, 2, 'CANADA' );
   
   SELECT COUNT(LNAME) FROM PERSON_FIELD ;
   
##   Write a query to find the number of rows in the Persons table. 
   SELECT COUNT(*) AS RowCount FROM PERSON_FIELD;
   
##   Write an SQL query to show the population of the Country table for the first 3 rows. (Hint: Use LIMIT) 
    SELECT * FROM COUNTRY_FIELD WHERE POPULATION LIMIT 3;
	SELECT POPULATION FROM COUNTRY_FIELD  LIMIT 3;
   
##   Write a query to print 3 random rows of countries. (Hint: Use rand() function and LIMIT) 
     SELECT * FROM COUNTRY_FIELD ORDER BY RAND() LIMIT 3;
     
##  List all persons ordered by their rating in descending order.  
   SELECT * FROM PERSON_FIELD ORDER BY RATING DESC;
   
##   Find the total population for each country in the Persons table.
    SELECT COUNTRY_NAME, SUM(POPULATION) AS TOTAPOPULTAION FROM PERSON_FIELD GROUP BY COUNTRY_NAME;
    
##   Find countries in the Persons table with a total population greater than 50,000 
      SELECT COUNTRY_NAME, SUM(POPULATION) AS TOTAPOPULTAION FROM PERSON_FIELD GROUP BY COUNTRY_NAME HAVING SUM(POPULATION) > 50000;
      
##  List the total number of persons and average rating for each country, but only for countries with more than 2 persons, 
##  ordered by the average rating in ascending order.
	
    SELECT COUNTRY_NAME,COUNT(*) AS TotalPerson, AVG(RATING) AS AverageRating FROM PERSON_FIELD GROUP BY COUNTRY_NAME HAVING COUNT(*) > 2
    ORDER BY AverageRating ASC;
    
    
##  Perform inner join, Left join, and Right join on the tables. 

    ##  INNER JOIN
    SELECT COUNTRY_FIELD.ID,COUNTRY_FIELD.COUNTRY_NAME, PERSON_FIELD.FName,PERSON_FIELD.Lname, PERSON_FIELD.POPULATION 
    FROM PERSON_FIELD INNER JOIN COUNTRY_FIELD 
    ON PERSON_FIELD.COUNTRY_ID=COUNTRY_FIELD.ID;
    
    ##  RIGHT JOIN
    SELECT COUNTRY_FIELD.ID,COUNTRY_FIELD.COUNTRY_NAME, PERSON_FIELD.FName,PERSON_FIELD.Lname, PERSON_FIELD.POPULATION,COUNTRY_FIELD.AREA 
    FROM PERSON_FIELD RIGHT JOIN COUNTRY_FIELD 
    ON PERSON_FIELD.COUNTRY_ID=COUNTRY_FIELD.ID;
    
    ##  LEFT JOIN    
	SELECT COUNTRY_FIELD.ID,COUNTRY_FIELD.COUNTRY_NAME, PERSON_FIELD.FName,PERSON_FIELD.Lname FROM PERSON_FIELD 
    LEFT JOIN COUNTRY_FIELD 
    ON PERSON_FIELD.COUNTRY_ID=COUNTRY_FIELD.ID;
 

##  List all distinct country names from both the Country and Persons tables.     
    SELECT DISTINCT COUNTRY_NAME FROM COUNTRY_FIELD 
    UNION 
    SELECT DISTINCT COUNTRY_NAME FROM PERSON_FIELD;
    
##  List all country names from both the Country and Persons tables, including duplicates.    
    SELECT  COUNTRY_NAME FROM COUNTRY_FIELD 
    UNION ALL
    SELECT  COUNTRY_NAME FROM PERSON_FIELD;
    
##  Round the ratings of all persons to the nearest integer in the Persons table.
   SELECT ID,FNAME,LNAME,POPULATION, ROUND(RATING) AS RATINGROUNDED, COUNTRY_ID,COUNTRY_NAME FROM PERSON_FIELD;


## Subqueries and Views
##    Find the number of persons in each country
    SELECT COUNTRY_FIELD.COUNTRY_NAME,COUNT(PERSON_FIELD.ID) AS NUMBERS_OF_PERSON FROM COUNTRY_FIELD LEFT JOIN PERSON_FIELD ON
    COUNTRY_FIELD.ID = PERSON_FIELD.COUNTRY_ID GROUP BY COUNTRY_FIELD.COUNTRY_NAME;
    
##   Find the number of persons in each country sorted from high to low.
   SELECT COUNTRY_FIELD.COUNTRY_NAME,COUNT(PERSON_FIELD.ID) AS NUMBERS_OF_PERSON FROM COUNTRY_FIELD LEFT JOIN PERSON_FIELD ON
    COUNTRY_FIELD.ID = PERSON_FIELD.COUNTRY_ID GROUP BY COUNTRY_FIELD.COUNTRY_NAME ORDER BY NUMBERS_OF_PERSON DESC; 
    
##  Find out an average rating for Persons in respective countries if the average is greater than 3.0 
  SELECT COUNTRY_FIELD.COUNTRY_NAME, AVG(PERSON_FIELD.RATING) AS AVGRATING FROM COUNTRY_FIELD JOIN  PERSON_FIELD  ON 
  COUNTRY_FIELD.ID = PERSON_FIELD.ID GROUP BY COUNTRY_FIELD.COUNTRY_NAME HAVING AVG(PERSON_FIELD.RATING) > 3.0;
  
##   Find the countries with the same rating as the USA. (Use Subqueries) 
  SELECT COUNTRY_NAME,RATING FROM PERSON_FIELD WHERE RATING =(SELECT MAX(RATING) FROM PERSON_FIELD WHERE COUNTRY_NAME = 'USA');
 
##  Select all countries whose population is greater than the average population of all nations.
SELECT * FROM COUNTRY_FIELD WHERE POPULATION > (SELECT avg(POPULATION) FROM COUNTRY_FIELD) 

