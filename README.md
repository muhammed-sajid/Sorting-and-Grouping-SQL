# Sorting-and-Grouping-SQL

## TABLES
# Person Fields
<img width="580" height="313" alt="image" src="https://github.com/user-attachments/assets/b04afc1b-a517-4ffe-b578-b0b97cfd6474" />
# Country Fields
<img width="367" height="282" alt="image" src="https://github.com/user-attachments/assets/025268b0-13ab-4aeb-89a0-0ea2e62ff876" />

##  Write an SQL query to print the first three characters of Country_name from the Country table
SELECT LEFT(COUNTRY_NAME, 3 ) AS COUNTRY_NAME FROM COUNTRY_FIELD;
<img width="162" height="252" alt="image" src="https://github.com/user-attachments/assets/457377d8-f7c4-45fd-8340-5864f2a220bf" />

##  Write an SQL query to concatenate first name and last name from Persons table. 
SELECT CONCAT(FNAME, ' ' ,LNAME) AS FULLNAME FROM PERSON_FIELD;
<img width="165" height="288" alt="image" src="https://github.com/user-attachments/assets/506c7a06-8360-4aab-8370-24638d1e340a" />

##  Write an SQL query to count the number of unique country names from Persons table. 
SELECT COUNT(DISTINCT COUNTRY_NAME) AS COUNTRYS FROM PERSON_FIELD;
<img width="182" height="95" alt="image" src="https://github.com/user-attachments/assets/30a35863-0044-4073-99b1-3f44a697cf1a" />

##  Write a query to print the maximum population from the Country table.
SELECT MAX(POPULATION ) FROM COUNTRY_FIELD;
<img width="177" height="80" alt="image" src="https://github.com/user-attachments/assets/0bba8e8c-00b5-4cfd-bed6-5c705d483de1" />

##  Write a query to print the minimum population from Persons table. 
  SELECT MIN(POPULATION ) FROM PERSON_FIELD;   
  <img width="152" height="67" alt="image" src="https://github.com/user-attachments/assets/b51190e9-967a-4a32-b5c9-8a4c61225caf" />

##    Insert 2 new rows to the Persons table making the Lname NULL. Then write another query to count Lname from Persons table.
   INSERT INTO PERSON_FIELD(Id, Fname, Lname, Population, Rating, Country_Id, Country_name) VALUES(11, 'Bibin', NULL , 20000, 3.5, 1, 'USA' ),
   (12, 'Elon', NULL , 200000, 4.5, 2, 'CANADA' );
   
   SELECT COUNT(LNAME) FROM PERSON_FIELD ;
<img width="122" height="58" alt="image" src="https://github.com/user-attachments/assets/65a46961-9024-40de-9950-446998817951" />

##   Write a query to find the number of rows in the Persons table. 
   SELECT COUNT(*) AS RowCount FROM PERSON_FIELD;
   <img width="353" height="125" alt="image" src="https://github.com/user-attachments/assets/1d52052b-f002-4c74-bdb6-d38296347a01" />

   
##   Write an SQL query to show the population of the Country table for the first 3 rows. (Hint: Use LIMIT) 
    SELECT * FROM COUNTRY_FIELD WHERE POPULATION LIMIT 3;
    <img width="137" height="107" alt="image" src="https://github.com/user-attachments/assets/8a701bbb-f6ff-41b5-8a1d-87e4e737f525" />
	SELECT POPULATION FROM COUNTRY_FIELD  LIMIT 3;
   <img width="368" height="113" alt="image" src="https://github.com/user-attachments/assets/8cbec953-ebb1-4888-a703-fd65c2a9d9f8" />

##   Write a query to print 3 random rows of countries. (Hint: Use rand() function and LIMIT) 
     SELECT * FROM COUNTRY_FIELD ORDER BY RAND() LIMIT 3;
<img width="672" height="305" alt="image" src="https://github.com/user-attachments/assets/c86ac509-d882-4544-988a-a4a49cfd9ac1" />

##  List all persons ordered by their rating in descending order.  
   SELECT * FROM PERSON_FIELD ORDER BY RATING DESC;   
<img width="295" height="203" alt="image" src="https://github.com/user-attachments/assets/c8b7e3cd-91e7-4fcb-8313-8683b01a8fe1" />

##   Find the total population for each country in the Persons table.
    SELECT COUNTRY_NAME, SUM(POPULATION) AS TOTAPOPULTAION FROM PERSON_FIELD GROUP BY COUNTRY_NAME;
<img width="292" height="190" alt="image" src="https://github.com/user-attachments/assets/d6157ecf-e7b0-4b55-b53b-20e3b1d2ab8e" />

##   Find countries in the Persons table with a total population greater than 50,000 
      SELECT COUNTRY_NAME, SUM(POPULATION) AS TOTAPOPULTAION FROM PERSON_FIELD GROUP BY COUNTRY_NAME HAVING SUM(POPULATION) > 50000;
      <img width="366" height="57" alt="image" src="https://github.com/user-attachments/assets/0a66f037-03af-4131-b564-8b6a89066d4c" />

##  List the total number of persons and average rating for each country, but only for countries with more than 2 persons, 
##  ordered by the average rating in ascending order.
	
    SELECT COUNTRY_NAME,COUNT(*) AS TotalPerson, AVG(RATING) AS AverageRating FROM PERSON_FIELD GROUP BY COUNTRY_NAME HAVING COUNT(*) > 2
    ORDER BY AverageRating ASC;
<img width="460" height="287" alt="image" src="https://github.com/user-attachments/assets/4a05b393-084d-4880-8def-456b00018afc" />

##  Perform inner join, Left join, and Right join on the tables. 

    ##  INNER JOIN
    SELECT COUNTRY_FIELD.ID,COUNTRY_FIELD.COUNTRY_NAME, PERSON_FIELD.FName,PERSON_FIELD.Lname, PERSON_FIELD.POPULATION 
    FROM PERSON_FIELD INNER JOIN COUNTRY_FIELD 
    ON PERSON_FIELD.COUNTRY_ID=COUNTRY_FIELD.ID;
    <img width="532" height="331" alt="image" src="https://github.com/user-attachments/assets/2dae32b8-d088-464d-becf-13437522d347" />
    ##  RIGHT JOIN
    SELECT COUNTRY_FIELD.ID,COUNTRY_FIELD.COUNTRY_NAME, PERSON_FIELD.FName,PERSON_FIELD.Lname, PERSON_FIELD.POPULATION,COUNTRY_FIELD.AREA 
    FROM PERSON_FIELD RIGHT JOIN COUNTRY_FIELD 
    ON PERSON_FIELD.COUNTRY_ID=COUNTRY_FIELD.ID;
    <img width="362" height="292" alt="image" src="https://github.com/user-attachments/assets/9877aa16-4f89-48f1-a32b-8bd775180c52" />
    ##  LEFT JOIN    
	SELECT COUNTRY_FIELD.ID,COUNTRY_FIELD.COUNTRY_NAME, PERSON_FIELD.FName,PERSON_FIELD.Lname FROM PERSON_FIELD 
    LEFT JOIN COUNTRY_FIELD 
    ON PERSON_FIELD.COUNTRY_ID=COUNTRY_FIELD.ID;
    <img width="362" height="293" alt="image" src="https://github.com/user-attachments/assets/02cbe1dd-cf2f-41d6-a6eb-6052c8b5b866" />
##  List all distinct country names from both the Country and Persons tables.     
    SELECT DISTINCT COUNTRY_NAME FROM COUNTRY_FIELD 
    UNION 
    SELECT DISTINCT COUNTRY_NAME FROM PERSON_FIELD;
<img width="162" height="507" alt="image" src="https://github.com/user-attachments/assets/b3f93f64-9fe1-45cd-80ea-66203c1ad3d3" />

##  List all country names from both the Country and Persons tables, including duplicates.    
    SELECT  COUNTRY_NAME FROM COUNTRY_FIELD 
    UNION ALL
    SELECT  COUNTRY_NAME FROM PERSON_FIELD;
<img width="692" height="287" alt="image" src="https://github.com/user-attachments/assets/94062255-398e-46fd-8ef7-6bdb17175917" />


##  Round the ratings of all persons to the nearest integer in the Persons table.
   SELECT ID,FNAME,LNAME,POPULATION, ROUND(RATING) AS RATINGROUNDED, COUNTRY_ID,COUNTRY_NAME FROM PERSON_FIELD;
<img width="322" height="247" alt="image" src="https://github.com/user-attachments/assets/beaabb20-6071-4678-8cf6-84df6bb74079" />

## Subqueries and Views
##    Find the number of persons in each country
    SELECT COUNTRY_FIELD.COUNTRY_NAME,COUNT(PERSON_FIELD.ID) AS NUMBERS_OF_PERSON FROM COUNTRY_FIELD LEFT JOIN PERSON_FIELD ON
    COUNTRY_FIELD.ID = PERSON_FIELD.COUNTRY_ID GROUP BY COUNTRY_FIELD.COUNTRY_NAME;
<img width="326" height="240" alt="image" src="https://github.com/user-attachments/assets/e751fa9e-6729-42e4-9f08-e6f1c9d033a6" />

##   Find the number of persons in each country sorted from high to low.
   SELECT COUNTRY_FIELD.COUNTRY_NAME,COUNT(PERSON_FIELD.ID) AS NUMBERS_OF_PERSON FROM COUNTRY_FIELD LEFT JOIN PERSON_FIELD ON
    COUNTRY_FIELD.ID = PERSON_FIELD.COUNTRY_ID GROUP BY COUNTRY_FIELD.COUNTRY_NAME ORDER BY NUMBERS_OF_PERSON DESC; 
<img width="327" height="261" alt="image" src="https://github.com/user-attachments/assets/7150b9de-4cc7-4763-bfd3-0fc91b71cc08" />

##  Find out an average rating for Persons in respective countries if the average is greater than 3.0 
  SELECT COUNTRY_FIELD.COUNTRY_NAME, AVG(PERSON_FIELD.RATING) AS AVGRATING FROM COUNTRY_FIELD JOIN  PERSON_FIELD  ON 
  COUNTRY_FIELD.ID = PERSON_FIELD.ID GROUP BY COUNTRY_FIELD.COUNTRY_NAME HAVING AVG(PERSON_FIELD.RATING) > 3.0;
<img width="228" height="120" alt="image" src="https://github.com/user-attachments/assets/a6e851ad-64f9-4c6f-9369-7f322539cb08" />

##   Find the countries with the same rating as the USA. (Use Subqueries) 
  SELECT COUNTRY_NAME,RATING FROM PERSON_FIELD WHERE RATING =(SELECT MAX(RATING) FROM PERSON_FIELD WHERE COUNTRY_NAME = 'USA');
<img width="363" height="96" alt="image" src="https://github.com/user-attachments/assets/90f36e52-958d-427f-825e-36b200ca5b38" />

##  Select all countries whose population is greater than the average population of all nations.
SELECT * FROM COUNTRY_FIELD WHERE POPULATION > (SELECT avg(POPULATION) FROM COUNTRY_FIELD) 
![Uploading image.png…]()

