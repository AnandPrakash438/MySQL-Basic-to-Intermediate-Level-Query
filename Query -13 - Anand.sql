# COLUMNS- Product line, product name, quantity in stock, buy price FROM TABLE- products, CONDITION Product line=Motor cycle, 
#buy price is greater than 50.

select productLine,productName,quantityInStock,buyPrice from classicmodels.products Where not  productLine<>'Motorcycles';

# COLUMNS Product Name, Buy price , MSRP From Table = Products, Condition - Buy Price is less than 50, and  MSRP is great than 100.

select productName,buyPrice,MSRP from classicmodels.products;
select productName,buyPrice,MSRP from classicmodels.products where buyPrice<50 and MSRP>100;

# COLUMNS Product Name, Buy price , MSRP From Table = Products, Condition - Buy Price greater than 50, or  MSRP is less than 100.
Select productName,buyPrice,MSRP from classicmodels.products;
Select productName,buyPrice,MSRP from classicmodels.products where not buyPrice>50 and MSRP<100;

/*1. Get all the information from customers
 #in which credit limit is greater than 50,000
 #and smaller than 1,00,000 and city is 'NYC'?*/
select * from classicmodels.customers;
select * from classicmodels.customers where creditLimit>50000 and creditLimit<100000 and City='NYC';

/*2. Get employee no., first name and report to from employees
 in which the employee reports to either 1143 or 1002.*/
Select employeeNumber,firstName,reportsTo from classicmodels.employees;
Select employeeNumber,firstName,reportsTo from classicmodels.employees where reportsTo=1143 or reportsTo=1002;

/* 3. Extract product line, quantity in stock and buy price from products
 in which there should not be any 'Classic Cars' in product line column.*/
 
 select productLine,quantityInStock,buyPrice from classicmodels.products;
 select productLine,quantityInStock,buyPrice from classicmodels.products 
 where productLine<>'Classic Cars';

select productLine,quantityInStock,buyPrice from classicmodels.products 
where not productLine='Classic Cars';

/*4.Get all the information from orders in 
which there is customer number should not be between 300 and 450*/

select * from classicmodels.orders 
where Not customerNumber between 300 and 450;

/*5. Get employee no., first name and report to from employees
 in which the employee reports to 1056,1088,1621.*/
 
select employeeNumber,firstName,reportsTo from classicmodels.employees
 where reportsTo in (1056,1088,1621);
 
 #---------------------------------------------------------------------------------------------------------------------------------------------
 
 /*1. Write a query to show all the information from country table in sakila database,
 where category_id is greater than equals to 44 and smaller than equals to 72. */
 
 select * from sakila.country
 where country_id>=44 and country_id<=72;
 
 /*2. Write a query to show First name, Last name from actor in 
 which first name is 'PENELOPE' OR last name is 'NOLTE' */
 
 select first_name,last_name from sakila.actor
 where first_name='PENELOPE' or last_name='NOLTE';
 
 /*3. Write a query to show all the records from actor ,
 but don't show the record of the person who have last name 'NOLTE'*/
 
 select * from sakila.actor
 where not last_name='NOLTE';
 
 /*4. Write a query to show Address ID, City ID, District from Table - address
 where district is West Bengali or Texas or Taipei. NOTE:- Use IN Operator*/
 
 Select address_id,city_id,district from sakila.address
 where district='West Bengali' or district='Texas' or district='Taipei';	#without IN Operator
 
 Select address_id,city_id,district from sakila.address
 where district not in ('West Bengali','Texas','Taipei');
 
 /*5. Write a query to show Payment ID, Amount in Table - Payment
 which Amount is between 3 and 8 NOTE:- Use Between Operator*/
 
 select payment_id,amount from sakila.payment where amount>3 and amount<8; # without Between Operator
  select payment_id,amount from sakila.payment where amount between 3 and 8; # with Between Operator
  
  /*6. Write a query to show customer id, first name from Customer Table 
  where First name starts with 'S'.*/
  
  select customer_id,first_name from sakila.customer where first_name like 'S%';
  
  /*7 . Write a query to show customer id, first name from Customer Table 
  where First name ends with 'A'.*/
  
  SELECT customer_id,first_name from sakila.customer where 
  first_name like '%A';
  
  /*8 . Write a query to show All records  from Customer Table 
  where First name starts with 'B' ends with 'A'.*/
  
  select * from sakila.customer
  where first_name LIKE 'B%A';
  
/*9 . Write a query to show All records  from Customer Table 
where last name starts with 'AL' */

select * from sakila.customer 
where last_name like 'AL%';

/*10 . Write a query to show All records  from Customer Table 
where First name contains  'O' */

select * from sakila.customer
where first_name like '%AA%';

/*11 . Write a query to show All records  from Customer Table 
where First name's second character must be 'A' */

select * from sakila.customer
where first_name like '_A%';

/*12 . Write a query to show All records  from Customer Table 
where Last name's third character must be 'R' */

select * from sakila.customer
where last_name like '__R%';

/*13 . Write a query to show All records  from Customer Table 
where Last name's second last character must be 'A' */

SELECT * from sakila.customer 
where last_name like '%A_';


#------------------------------------------------------------------------------------------------------------------------------
# --------------Functions----------
#--1--sum()----

/* 1 write the query with returns the sum of all amount column in the payment table   */

select sum(amount) from sakila.payment;

#--2--Count()----

/* 2 write a query to count number of actors from table Actor    */

select count(actor_id) from sakila.actor;

#--3--Max()----

/* 3   Write a query to find maximum value in amount column in payment table   */

select max(amount) from sakila.payment;

#--4--Min()----

/* 4   Write a query to find Minimum value in amount column in payment table   */

select min(amount) from sakila.payment;

#--5--Avg()----

/* 5   Write a query to find Avg value in amount column in payment table   */

select avg(amount) from sakila.payment;

/* Q -6   write a query to return
			a) number of employees in employees table 
            b) sum of amount from payments table 
			c) average of amount from payments table
            d) maximum value of priceEach from orders details table
            e) minimum value of priceEach from orders details table*/
			
# 6.a) 
select count(employeeNumber)  from classicmodels.employees;

#6.b) sum of amount from payments table 
select sum(amount) from classicmodels.payments;

# 6 c) average of amount from payments table

select avg(amount) from classicmodels.payments;

# 6 d) maximum value of priceEach from orders details table

select max(priceEach) from classicmodels.orderdetails;

 #6 e) minimum value of priceEach from orders details table
 
 select min(priceEach) from classicmodels.orderdetails;
 
 #----------------------------------------------------------------------------------------
 
 # 1 -  Distinct()-
 # write a query to find unique values of report to Column From Employess Table
 
 select distinct(reportsTo) from classicmodels.employees;
 
 select count(reportsTo) from classicmodels.employees;
 
 # write a query to find Number of unique values of reportto Column From Employess Table
 
 select count(distinct(reportsTo)) from classicmodels.employees;
 
 #---------------------------------------------------------------------------
 
 # 1 - order by -asc-
 
 /* write a query to get all the information from orders table 
 and sort the information in ascending order by customer number */
 
 select * from classicmodels.orders order by customerNumber asc;
 
 /* write a query to get all the information from orders table 
 and sort the information in descending order by customer number */
 
 select * from classicmodels.orders order by customerNumber desc;
 
 /* write a query to get status,customer_Number - Alias C_ID, from orders table
 in which status is 'cancelled'
 and sort the information in descending order by customer number */
 
 select status,customerNumber as C_ID from classicmodels.orders where status='cancelled' 
 order by customerNumber desc;
 
 /* write a query to get office code,city,country from offices table in ascending order by 
 city */
 
 select officeCode,city,country from classicmodels.offices order by City asc;
 
 
 /* write a query to find unique job title from employees table in Descending order */
 
 select distinct(jobTitle) as Designation from classicmodels.employees order by jobTitle desc;
 
 /* Write a query from table products to find product line wise quantity in stock */
 
 select productLine,quantityInStock from classicmodels.products;	#without condition
 
 select productLine,Sum(quantityInStock)as Quantity from classicmodels.products group by productLine ;		#with condition
 
 select productLine,max(quantityInStock)as Quantity from classicmodels.products group by productLine ;
 
 select productLine,min(quantityInStock)as Quantity from classicmodels.products group by productLine ;
 
 select productLine,count(quantityInStock)as Quantity from classicmodels.products group by productLine ;
 
 select productLine,avg(quantityInStock)as Quantity from classicmodels.products group by productLine ;
 
 /* Write a query to get product line wise quantity in stock, buy price  
 where buy price is greater than 50 in products Table */
 
 select productLine,Sum(quantityInStock),buyPrice from classicmodels.products
 group by productLine,buyPrice 
 having buyPrice>50;
 
 
 select buyPrice,productLine,Sum(quantityInStock) from classicmodels.products group by productLine,buyPrice having buyPrice>50;
 
 /* Write a query to get client id wise invoice total from invoices in invoicing database 
 where payment total is 0*/
 
 select client_id,Sum(invoice_total),payment_total from invoicing.invoices 
 group by client_id,payment_total;
 
 select Sum(invoice_total),payment_total from invoicing.invoices 
 group by payment_total,client_id;
 
 /* Write a query to get date wise amount from payments table */
    
select date,Sum(amount) from invoicing.payments group by date;

/* Write a query to get how many store_ID are there in each film id in inventory table of sakila database */

select film_id,Count(store_id) from sakila.inventory group by film_id;
/* Write a query to find number of inventory id for each customer id from rental table in sakila Database  */

select customer_id,Count(inventory_id) from sakila.rental group by customer_id;

/* Write a query to find how many address are there in each district from address table in Sakila Database */

select district,count(address) from sakila.address group by district;

select district,address from sakila.address;

/* Aggregate Function - 
Sum -  Numeric
Count - Numeric, Text, Date
Min -  Numeric, Date 
Max -  Numeric, Date
Avg -  Numeric
-----------------------------------------------------
Numeric Column -Sum, Count, Min, Max, Avg
Text Column - Count
Date Column - Count, Min, Max 
*/

/* Write a query to get average of quantity in stock of product line in products table Classicmodels Db */

select productLine as Product_Name,avg(quantityInStock) as Quantity from classicmodels.products group by productLine;

/* Write a query to get average of quantity in stock of product line in descending order in products table Classicmodels Db */

select productLine,avg(quantityInStock) as Qty from classicmodels.products group by productLine order by Qty desc;

/* Write a query to find Customer Number wise total Amount 
And sort the customer number in Desc Order from payments table in Classic model database */

select customerNumber as Customer_Number,Sum(amount) as Total_Amount from classicmodels.payments group by customerNumber order by customerNumber Desc;

/* Write a query to find Minimum amount for each Customer Number  
And sort the customer number in Asc Order from payments table in Classic model database */

select customerNumber as Customer_Number,min(amount) As Minimum_Amount from classicmodels.payments group by customerNumber order by customerNumber asc;

/* Write a query to find how many check number given to each customer Number  
And sort the Check Number in Desc Order from payments table in Classic model database */

select customerNumber as Client_Number,count(checkNumber) as Check_Number from classicmodels.payments
 group by customerNumber order by Check_Number desc;
 
 /* Write a query to find how many check number given to each customer Number  
where customer number is 141 from payments table in Classic model database */

select customerNumber,count(checkNumber) from classicmodels.payments group by customerNumber
 having customerNumber=141;

 /* Write a query to get average of quantity in stock of product line
 in descending order in products table Classicmodels Db 
 where average quantity in stock is greater than 5000 */

 Select productLine,avg(quantityInStock) 
 from classicmodels.products 
 group by productLine having avg(quantityInStock)>5000
 order by productLine desc ;
 
 /* Write a query to get average of quantity in stock of product line
  where quantity in stock is greater than 5000
 in descending order in products table Classicmodels Db 
 */
 
 Select productLine,avg(quantityInStock) as Quantity_Stock from classicmodels.products  where quantityInStock>5000 group by productLine 
 order by productLine desc;
 
 #where average quantity in stock is greater than 5000 
 #where quantity in stock is greater than 5000
 #3. WHERE -is used when condition is on rows/records
#4. HAVING - is used when condition is on group column.

/* Write a query to get 
product line wise quantity in stock
Where product line ='Planes'
 from Produtcs Table  */ 
select productLine,Sum(quantityInStock) from classicmodels.products Where productLine='Planes' group by productLine ;

#when condition is on rows /Records then we use WHERE CLAUSE
#Example condition on productLine,quantityInStock.

/* Write a query to get 
product line wise quantity in stock
Where quantityInStock>5000
 from Produtcs Table  */ 
 
 Select productLine,Sum(quantityInStock) from classicmodels.products 
 where quantityInStock>5000 Group By productLine  ;
 
 
 

#When condition is on aggregate function column then we use HAVING CLAUSE
#Example condition on Sum(quantityInStock)

/* Write a query to get 
product line wise quantity in stock
Where Sum(quantityInStock)>50000
 from Produtcs Table  */ 
 
select productLine,sum(quantit0yInStock) from classicmodels.products group by productLine
 having Sum(quantityInStock)>50000;
 
 /*Write a query to get client ID wise average amount from payments Table in invoicing database
 where amount is smallar Than 50 and average amount is greater than 40 */
 
 #Select client_id,Avg(amount) from invoicing.payments  where amount>40 AND where amount<50 Group by client_id ;
 
 Select client_id,Avg(amount) from invoicing.payments Where amount<50 Group by client_id having Avg(amount)>40;
 
/* Write a query to get country wise maximum credit limit
 where credit limit is greater than 50000 and 
Maximum credit limit is smaller than 150000
 and sort the Max(Credit Limit) in Asceding order in customers Table
from Classicmodels Database   */

Select country,Max(creditLimit)
 from classicmodels.customers
 where creditLimit>50000
 group by country 
 having Max(creditLimit)<150000
 order by Max(creditLimit) Asc;
 
 #--------------------------------------------------------------------------------------------------------------
 # ----Text Functions ----
 
 #Concat()
 
 # Write a query to add first name and last name from employees tables in classicmodels database.
 select firstName,lastName from classicmodels.employees;
 select Concat(firstName,' ',lastName) as Full_Name from classicmodels.employees;
 
 Select concat('C-TECH',' ','Runs',' ','By',' ','Anand Prakash') as Institute;
 
 #----CONCAT_WS()----
 
 /* Write a query to add First Name,Last Name and E-Mail from Employees Table from Classicmodels DB*/
 
 Select firstName,lastName,email from classicmodels.employees;
 Select Concat_WS('>>>>',firstName,lastName,email) As Full_Name_and_E_Mail  from classicmodels.employees;
 
 #----LCASE()------LOWER()------
 
 /* Write a query to convert first name in lower case from Employees Table from Classicmodels DB */
 
 Select firstName from classicmodels.employees;
 Select LCASE(firstName) from classicmodels.employees;
 Select LOWER(firstName) from classicmodels.employees;
  Select LOWER(firstName),LCASE(firstName) from classicmodels.employees;
 
 /* Write a query to add first name and last name from Actor table in Sakila Database. 
 The Result should be in Lower Case*/
 
 select first_name,last_name from sakila.actor;
 select  LCASE(Concat(first_name,' ',last_name)) As Full_Name from sakila.actor;
 
 /*Write a query to add firt Name, Last Name,E-MAIL-ID from customer table in Sakila Database
 using (>>>>) separater
  The result should be in Lower Case */
  
  select LCASE(CONCAT_WS(' ,',first_name,last_name,email)) As Full_Name_EMail from sakila.customer;
  
  #-----UCASE()-----UPPER()-----

 /* Write a query to get last name in UPPER CASE from Employees Table in Classicmodels Database  */
 
 Select lastName from classicmodels.employees;
 
  Select UCASE(lastName) from classicmodels.employees;
  
   Select UPPER(lastName) from classicmodels.employees;
   
    Select lastName, UPPER(
    lastName), UCASE(lastName) from classicmodels.employees;
    
#------Left()- ------

/* Write a query to extract two characters from left of E-Mail ID from Employees Table from Classmodels Database */

select email from classicmodels.employees;
Select left(email,2) from classicmodels.employees;

#----Right()-------

/* Write a query to extract four characters from Right of E-Mail ID from Employees Table from Classmodels Database */ 
 
 select email from classicmodels.employees;
 select Right(email,4) from classicmodels.employees;
 
 #-----Mid()--------
 
 /* Write a query to extract five characters starting from third character  of E-Mail ID from Employees Table from Classmodels Database */
 
 select email from classicmodels.employees;
 select email, Mid(email,3,5) from classicmodels.employees;
 
 #-----DAY()--------
 select day(Now());
 select dayname(now());
 
 /* Write a query to extract day from return date Column from rental table in sakila database */
 
 Select return_date from sakila.rental;
  Select Day(return_date) from sakila.rental;
 
 #-----MONTH()--------
 
 select Month(Now());
 select monthname(Now());
 
 /* Write a query to extract month from rental date Column from rental table in sakila database */
 
 Select rental_date from sakila.rental;
 Select Month(rental_date) from sakila.rental;
 
 /* Display all the payments detail from sakila database where payment is done on 8th of July */
 
 select * from payment 
where month(payment_date)=7 and Day(payment_date) =8;

/* Display all the payments detail from sakila database where payment is done on 27 of July  */
select * from payment 
where month(payment_date)=7 and Day(payment_date)=27;

 
 
 
 #-----YEAR()--------
 
 select year('1986-09-02');
 
 
 /* Write a query to extract year from last_update Column from rental table in sakila database */
 
 Select last_update from sakila.rental;
 Select Year(last_update) from sakila.rental;


/* Write a query to extract day,Month,Year from last update Column from rental table in sakila database */

Select last_update from sakila.rental;
Select Day(last_update), Month(last_update), Year(last_update) from sakila.rental;

/* Display all the payments detail from sakila database where payment is done From July 2005 To December 2005  */

select * from payment where
year(payment_date)=2005 and Month(payment_date)=7;

select * from payment where month(payment_date)=7 or 
month(payment_date)=8 or
month(payment_date)=9 or
month(payment_date)=10 or
month(payment_date)=11 or
month(payment_date)=12;



/* Write a query to extract day,Month,Year from last update Column in one Column (Use Alias-Last Update Date)
 from rental table in sakila database */

Select last_update from sakila.rental;
Select Day(last_update),Month(last_update), Year(last_update) from sakila.rental;

Select Concat(Day(last_update),'-',Month(last_update),'/',Year(last_update)) from sakila.rental;

Select Concat_ws('-',Day(last_update),Month(last_update), Year(last_update)) as Last_Update_Date from sakila.rental;

 #-----LENGTH()--------
 
 /* Write a query to find the length of E-Mail from customer Table in Sakila Database  */
 
 Select email from sakila.customer;
 Select email, Length(email) from sakila.customer;
 
  /* Write a query to find the length of First Name,Last Name, E-Mail from customer Table in Sakila Database  */
  Select first_name,last_name,email, Length(Concat(first_name,last_name,email)) As Length_3_Columns from sakila.customer;
 
 #-------REVERSE()- ---------
 
 /* Write a query to get E Mail in reverse order from customer table sakila database */
 
 Select email,Reverse(email) from sakila.customer;
 
 # Write a query to reverse characters of 'Anand Prakash'
 
 Select reverse('Anand Prakash');
 #-----------------------------------Trim()---------
 select length('  Anand Prakash  ');
 # Output=18
 
 select Length(trim('  Anand Prakash   '));
 # output - 13
 
 
 
 
 
 #----------------------NUMERIC FUNCTION-------------------------------------------------------------------------------------
 
 #-------ABS()- ---------------
 
 /* Write a query to convert -236,-0.456,722 into absolute/positive number  */
 
 Select ABS(-236),ABS(-0.456),ABS(.722);
 Select ABS(236),ABS(-0.456),ABS(.722);
 
  /* Write a query to make absolute of amount column  in payments table sakila database  */

select amount from sakila.payment;
Select ABS(amount) from sakila.payment;

#------ROUND()- --------

# Write a query to round of 234.15964 to Two decimal places.

Select Round(234.15964);     
Select Round(234.13154,2); 


#------NOW()- --------

/* Write a Query to display current date and time */

Select Now();			# Format - 'YYYY-MM-DD HH:MM:SS'




Select dayname(Now());


/* Write a query to extract Today's Day, Month, Year from current date and time */

Select Day(Now()),Month(Now()),Year(Now());
Select dayname(Now()),monthname(Now()),Year(Now());

#-------CURRENT_DATE()-  ----------

/* Write a query to display Today's date  */

Select Current_Date();

/* Write a query to extract day,Month,Year from Today's Date */

Select Day(Current_date()) DD, Month(current_date()) As MM,Year(current_date()) YYYY;

#------CURRENT_TIME()- -------------

/* Write a query to display Current_time  */

Select current_time();

#------HOUR()- ----MINUTE()- -------SECOND()- -------

/* Write a query to extract Hours,Minutes,Seconds from Current Time */

Select hour(current_time())as _HOUR,minute(current_time()),second(current_time());

# ------ DAYNAME()- --------

/* Write a query to find the weekday of date when India got freedom */

select dayname('1947-08-15');

Select dayname('1986-09-02');

/* Write a query to find the weekday of the last update date where inventory ID is 8 from inventory Table
in Sakila Database   */

Select inventory_id,Dayname(last_update) from sakila.inventory where inventory_id=8 ;

/* Write a query to find last update date where inventory ID is 8 */

Select inventory_id,last_update from sakila.inventory where inventory_id=8 ;

 /* Write a query to get 
product line wise quantity in stock
Where quantityInStock>5000
 from Produtcs Table  */ 
 
 # When condition is on Aggregate function column, We use HAVING, Example - Sum(quantityInStock)
 select productLine,Sum(quantityInStock) from classicmodels.products  group by productLine having Sum(quantityInStock)>5000   ;
 
 # When condition is on Normal column, We use WHERE, Example - quantityInStock
  select productLine,Sum(quantityInStock) from classicmodels.products Where quantityInStock>5000  group by productLine    ;
  
  /*Write a query to get client ID wise average amount from payments Table in invoicing database
 where amount is smallar Than 50 and average amount is greater than 40 */
 

 # Columns - client_id,Avg(amount)
 # Condition - Amount<50 And Avg(Amount)>40
 
 Select client_id,Avg(amount) from invoicing.payments Where amount<50 group by client_id Having Avg(amount) ;
 
 #----- ISNULL()- -------
 
 Select isnull('');
 Select * from classicmodels.offices;
 select isnull(state) from classicmodels.offices;
 select isnull(state) from classicmodels.offices where officeCode=4;
 
 #-----IFNULL()- --------
 
 /* Write a query to return 'No data Available' when there is A Null value in State Column, Offices Table
 ,Classicmodels Database */
 
 select State from classicmodels.offices;
 select IFNULL(State,'No Data Available') from classicmodels.offices;
#-------------------------------------------------------------------------------------------
#------SUBQUERY()- ----------

/* Write a query to get City,Phone,State,Country, Territory from Offices Table Classicmodels Database
 Where Country USA And Territory is NA. */
 
Select city,phone,state,country,territory from classicmodels.offices Where country='USA' and
 territory='NA'; 
 
/* Write a query to Display First Name from Customer Table Sakila Database where City ID (Address Table)
Above 200  */

#Select first_name from sakila.customer where     ;

# ------- JOIN-  ----------

# Inner Join
Select * from sakila.city;
Select * from sakila.country;

/* Write a query to show city name,country_id, Country Name from sakila database-Table-City,Country  */
# database_name.table_name.column_name

/* Write a query to get Actor ID Actor First Name,Actor Last Name And Film ID from 
sakila DB-Tables-Actor-Film Actor. */


Select sakila.actor.actor_id, sakila.actor.first_name, sakila.actor.last_name,sakila.film_actor.film_id
from sakila.actor Join sakila.film_actor
on sakila.actor.actor_id=sakila.film_actor.actor_id;

Select A.actor_id, A.first_name, A.last_name,F.film_id
from sakila.actor As A Join sakila.film_actor AS F
on A.actor_id=F.actor_id;

select * from sakila.actor;
select * from sakila.film_actor;

/* Write a query to show customer ID, Amount from Payment table and
 First Name,Last Name from Customer Table in Sakila Database */

Select P.customer_id,P.amount, C.first_name,C.last_name
from sakila.payment AS P Join sakila.customer AS C
on P.customer_id=sakila.C_id;

Select sakila.payment.customer_id,Sum(sakila.payment.amount), sakila.customer.first_name,sakila.customer.last_name
from sakila.payment Join sakila.customer
on sakila.payment.customer_id=sakila.customer.customer_id
group by sakila.payment.customer_id, sakila.customer.first_name, sakila.customer.last_name;

/* Write a query to show client name,City,Payment Total 
from Tables-Clients,Invoices---Database-Invoicing */

select C.name,C.city,I.payment_total 
from invoicing.clients AS C Join invoicing.invoices As I
on C.client_id=I.client_id;

/* Write a query to show Employee Number, First_Name,Job Title from Employees Table
 Office City from Offices Table-Classicmodels Database */
 # Database - Classicmodels
 # Tables -   employees --- Columns - employeeNumber,firstName,jobTitle
 # 			  offices ------Columns - city
 
 select E.employeeNumber,E.firstName,E.jobTitle, O.city
 from classicmodels.employees As E Join classicmodels.offices As O
 On E.officeCode=O.officeCode;
 
 /* Write a query to show Customer Name,City,Order Number,Status
 from table - Customers, And Orders from Classicmodels Database*/
 
 select C.customerName,C.city,O.orderNumber,O.status
 from classicmodels.customers As C Join classicmodels.orders As O
 On C.customerNumber=O.customerNumber;
/* Write a query to show Product Code,
Product Name from Products Table, Quantity Order, Price Each 
from Order Details Table Where Price Each is Greater Than 100.  */

select P.productCode,P.productName,O.quantityOrdered,O.priceEach 
from classicmodels.products As P Join classicmodels.orderdetails As O
ON P.productCode=O.productCode 
Where O.priceEach>=100 
order by O.priceEach Desc  ;

# ----- Left Join- ----------

/* Write a query to show film Title, Release Year, Language Name 
from Table-Film & Language where release year = 2006 and Sort the result by language name Z TO A */
/* Write a query to display Language of all the films with title which are release in 2006 */
  
select F.title,F.release_year,L.name 
from sakila.film as F Left Join	sakila.language as L
On F.language_id=L.language_id
Where  release_year=2006
order by L.name Desc   ;

select * from sakila.language;

/* Write a query to count the number of Film, Language name wise */

select Count(F.film_id),L.name 
from sakila.film as F right join sakila.language AS L
On F.language_id=L.language_id
group by L.name ;

# ------- SubQuery------------------------------------------------------------------------------------------------------------------

#------A query inside a query---------------
use property;
select * from customer;
select * from salesman;
select * from orders;

use classicmodels;
/*1. write a SQL query to find all the orders issued by the salesman 'James Hoog'. 
Return ord_no, purch_amt, ord_date, cu
stomer_id and salesman_id.*/
#general query
select name,salesman_id from salesman where name='James Hoog';
Select * from orders Where salesman_id=5001;

#using subquery;-
Select * from orders Where salesman_id=(select salesman_id from salesman where name='James Hoog');

/*2. write a SQL query to find all orders generated by 
London-based salespeople. 
Return ord_no, purch_amt, ord_date, customer_id, salesman_id.*/

Select * from orders where salesman_id=(Select salesman_id from salesman where city='London');

/*3.write a SQL query to find all orders generated by 
the salespeople who may work for customers whose id is 3007. 
Return ord_no, purch_amt, ord_date, customer_id, salesman_id.*/

Select * from orders where salesman_id=(Select salesman_id from customer where customer_id=3007);

/*4.write a SQL query to find the order values greater 
than the average order value of 10th October 2012. */

# (*) from orders where purch_amt> avg(purch amt) where ord date 10 oct 2012

Select * from orders where purch_amt>(Select avg(purch_amt) from orders where ord_date='2012-10-10');	#avg(purch_amt)=ord_date-2012-10-10

/*write a SQL query to find all the orders generated 
in New York city. */
# (*) from orders where city=new york(tables - orders, salesman(common=saleman_id))
select * from salesman;
Select salesman_id from salesman where city='New York';
select * from orders; 
Select * from orders where salesman_id=(Select salesman_id from salesman where city='New York');
Select * from orders where salesman_id=(Select salesman_id from salesman where city='London');

/* 6.  write a SQL query to determine the commission of 
the salespeople in Paris. Return commission. */
select commission from salesman where salesman_id=(select salesman_id from customer where city='Paris');
select commission from 
salesman where salesman_id=5006;

/* 7. Write a query to display all the customers whose ID is 2001 below the 
salesperson ID of Mc Lyon */
select * from customer where customer_id =(select salesman_id-2001 from salesman where name='Mc Lyon');
select * from customer where customer_id =3005;
select * from customer;

#-------Union and Union All-- -------------------------------
# We called it Set Operator.

select * from employees;
select * from best_employees;

Select E_Name,E_Salary from employees
Union all
Select B_Name,B_Salary from best_employees;

use property;

#-------CASE STATEMENT -   --------------

/* The Case Statement goes through conditions 
and returns a value when first condition met 
so, Once a condition is true, it will stop reading 
and return the result.

If no condition is true ,it returns the value in the ELSE clause

If there is no else part and no condition is true, It will return NULL.

Syntax - CASE
				WHEN condition1 THEN result 1
				WHEN condition2 THEN result 2
                WHEN condition3 THEN result 3
                ELSE result
         END; 
         
Syntax with table and columns names-

		Select order_ID,Quantity
        CASE
			WHEN Quantity >50 THEN 'The Quantity is more than 50'
            WHEN Quantity <50 THEN 'The Quantity is smallar than 50'
            
        ELSE  'The Quantity is 50' 
        END
        from orders; 
        */
use classicmodels;
select * from customers;
SELECT 
    customerNumber,
    city,
    creditLimit,
    CASE
        WHEN creditLimit < 100600 THEN 'less than l lakh 6 hundred'
        WHEN creditLimit > 100600 THEN 'More than l lakh 6 hundred'
        ELSE '1 lakh 6 hundred'
    END AS Limit_
FROM
    customers
ORDER BY creditLimit DESC; 


SELECT 
    customerNumber,
    city,
    creditLimit,
    CASE
        WHEN creditLimit < 100600 THEN 'Bad'
        WHEN creditLimit > 100600 THEN 'Good'
        ELSE '1 lakh 6 h
        
        undred'
    END AS Result
FROM
    customers
ORDER BY creditLimit DESC; 




/* Database - Classicmodels 
1. Write a query to get productName, productLine, Buy_Price from products table
and show  'Yes' if buy price is greater than 50 and 'No' if buy price is smaller than 40 */ 

Select productName,productLine,buyPrice,
case
		when buyPrice>50 then 'Yes'
        when buyPrice<40 then 'No'
        else 'value between 40 and 50'
End as Yes_50__No_40
from products;

/* Write a Query to show payment id and amount from payment table in sakila database 
also show if amount is greater than 4.99 then 'A', If Amount is smaller than 4.99 then 'C', If 
Amount is 4.99 then 'B' */
use sakila;
select payment_id,amount,
case
        When amount>4.99 Then 'A'
        
        When amount=4.99 Then 'B'
        else 'C'
 End as Amount
 from payment;
 
 /* Write a query to show all the customer where address id is between 5 and 10 */
 
 select * from customer where address_id between 5 and 10;
 
 #1. How can you classify customers based on their credit limit as High, Medium, or Low?
 select * from customers;
 
 SELECT customerNumber, customerName, 
       CASE 
           WHEN creditLimit >= 50000 THEN 'High'
           WHEN creditLimit >= 25000 THEN 'Medium'
           ELSE 'Low'
       END AS CreditCategory
FROM customers;

# 3. How do you identify customers from the USA and categorize them by city size?

SELECT customerNumber, customerName, city,
       CASE 
           WHEN city IN ('New York', 'Los Angeles', 'Chicago') THEN 'Large'
           WHEN city IN ('San Diego', 'Dallas', 'San Jose') THEN 'Medium'
           ELSE 'Small'
       END AS CitySize
FROM customers
WHERE country = 'USA';

#4. How do you assign a region to customers based on their country?

SELECT customerNumber, customerName, country,
       CASE 
           WHEN country IN ('USA', 'Canada', 'Mexico') THEN 'North America'
           WHEN country IN ('France', 'Germany', 'UK') THEN 'Europe'
           WHEN country IN ('Japan', 'China', 'Korea') THEN 'Asia'
           ELSE 'Other'
       END AS Region
FROM customers;

#5. Can you assign priority levels to customers based on their credit limit?

SELECT customerNumber, customerName, creditLimit,
       CASE 
           WHEN creditLimit >= 100000 THEN 'Platinum'
           WHEN creditLimit >= 75000 THEN 'Gold'
           WHEN creditLimit >= 50000 THEN 'Silver'
           ELSE 'Bronze'
       END AS PriorityLevel
FROM customers;

#6. How do you tag customers with missing postal codes as "Incomplete Data"?
select * from customers;

SELECT customerNumber, customerName, postalCode,
       CASE 
           WHEN postalCode IS NULL THEN 'Incomplete Data'
           ELSE 'Complete Data'
       END AS PostalCodeStatus
FROM customers;

#7. How can you display a customer’s payment terms based on credit limit thresholds?

SELECT customerNumber, customerName, creditLimit,
       CASE 
           WHEN creditLimit >= 75000 THEN 'Net 60 Days'
           WHEN creditLimit >= 50000 THEN 'Net 45 Days'
           ELSE 'Net 30 Days'
       END AS PaymentTerms
FROM customers;

#8. How do you highlight customers who are likely high spenders?
SELECT customerNumber, customerName, creditLimit,
       CASE 
           WHEN creditLimit >= 100000 THEN 'Very High Spender'
           WHEN creditLimit BETWEEN 50000 AND 99999 THEN 'High Spender'
           ELSE 'Regular Customer'
       END AS SpendingCategory
FROM customers;


#9. How do you classify customers based on whether they are local or international?

SELECT customerNumber, customerName, country,
       CASE 
           WHEN country = 'USA' THEN 'Local'
           ELSE 'International'
       END AS CustomerType
FROM customers;

# Identify customers from top countries (USA, UK, Germany) as "Top Country", others as "Other".

SELECT 
    customerName,
    CASE 
        WHEN country IN ('USA', 'UK', 'Germany') THEN 'Top Country'
        ELSE 'Other'
    END AS countryCategory
FROM customers;

# Check if a customer’s phone starts with "+1" for US numbers, otherwise label as "Non-US".

SELECT 
    customerName,
    CASE 
        WHEN phone LIKE '+1%' THEN 'US'
        ELSE 'Non-US'
    END AS phoneType
FROM customers;

# Identify customers with "+44" (UK), "+33" (France), "+49" (Germany), others as "Other"

SELECT 
    customerName,
    CASE 
        WHEN phone LIKE '+44%' THEN 'UK'
        WHEN phone LIKE '+33%' THEN 'France'
        WHEN phone LIKE '+49%' THEN 'Germany'
        ELSE 'Other'
    END AS phoneRegion
FROM customers;

#Flag customers from "Tax-Free" countries (USA, UAE, Singapore).

SELECT 
    customerName,
    CASE 
        WHEN country IN ('USA', 'UAE', 'Singapore') THEN 'Tax-Free'
        ELSE 'Taxed'
    END AS taxStatus
FROM customers;

#Group customers by revenue contribution: "Top Contributor" (>=100000), "Medium Contributor" (50000-99999), "Low Contributor" (<50000).

SELECT 
    customerName,
    CASE 
        WHEN totalRevenue >= 100000 THEN 'Top Contributor'
        WHEN totalRevenue BETWEEN 50000 AND 99999 THEN 'Medium Contributor'
        ELSE 'Low Contributor'
    END AS revenueCategory
FROM customers;











# ------- Limit- -----------

# How do you retrieve the first 5 rows from a table named employees?
select * from employees limit 5;

# How do you skip the first 10 rows and fetch the next 5 rows from the orders table
select * from orders limit 5 offset 10;

# How do you retrieve only the 11th row from the customers table
select * from customers limit 1 offset 10;

# How do you fetch the last 3 rows from a table named payments when the rows are ordered by amount in ascending order
select * from payments;

select * from payments order by amount asc limit 5;


/* Write a query to show product Line, Quantity in Stock of the product which has
  maximum quauntity in Stock from Products table Classicmodels database  */
  select * from classicmodels.products;
  select productLine,max(quantityInStock) from classicmodels.products 
  group by productLine
  order by max(quantityInStock) desc limit 5 offset 2    ;

select productLine,max(quantityInStock) from classicmodels.products 
  group by productLine
  order by max(quantityInStock) desc limit 6 offset 1  ;
  
  select customerName,creditLimit
  from classicmodels.customers
  order by creditLimit desc limit 6 offset 4;
  
  /* Write a query to show 20th to 30th order number which have largest total quantityOrdered from
  Orderdetails table classicmodel database*/
  
  select orderNumber,Sum(quantityOrdered) 
  from classicmodels.orderdetails
  group by orderNumber
  order by Sum(quantityOrdered) Desc 
  limit 11  offset 19 ; 
  
  select * from customers order by creditLimit Desc limit 1 offset 8;
  
  #---------Company Interview Question-Answer -----------------
  
  drop table sales_dashboard_anand;
  
  
  
  
  
  
  
  /*5.Report total payments for October 28, 2004. */
  #YYYY-MM-DD
  select paymentDate as Date,Sum(amount) As Total from classicmodels.payments 
  where paymentDate= '2004-10-28' group by paymentDate  ;
  
  #6.Report those payments greater than $100,000.
select * from classicmodels.payments where amount>100000; 

#7.List the products in each product line.
select distinct(productLine),productName from classicmodels.products order by productLine asc ;

/* 8.How many products in each product line?

9.What is the minimum payment received?
10.List all payments greater than twice the average payment. */






      
        







































 
 
 
 
 
 
 
 
 
 
 







