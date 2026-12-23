#created a database
CREATE DATABASE naijastay;

#instructed sql to run my query using the naijastay database.
USE naijastay;

#created bookings table and structured rows and columns
#and imported bookings files into sql database
CREATE TABLE bookings
(
	booking_id int primary key,
	guest_id int,
	room_id int,
	booking_date date,
	check_in_date date,
	check_out_date date,
	booking_status varchar(100),
	booking_channel varchar(100),
	nightly_rate_ngn int,
	discount_pct float 
);


#created guest table and structured the rows and columns
#and imported files into the databaste
CREATE TABLE guests (
  guest_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(100),
  phone VARCHAR(20),
  city VARCHAR(50),
  customer_segment VARCHAR(30),
  signup_date DATE
);

#created payments table and structured rows and columns
#and imported payments files into sql database
create table payments
(
	payment_id int primary key,
	booking_id int,
	payment_date date,
	amount_ngn int,
	payment_method varchar(100),
	payment_status varchar(100)
);

#created rooms table and structured rows and columns
#and imported rooms files into sql database
create table rooms 
(
  room_id INT PRIMARY KEY,
  room_number VARCHAR(10),
  floor_number INT,
  room_type VARCHAR(30),
  capacity_adults INT,
  base_rate_ngn DECIMAL(12,2)
);	

#created service_request table and structured rows and columns
#and imported service_request files into sql database
create table service_requests
(
	request_id int,
	booking_id int,
	request_date date,
	service_type varchar(100),
	priority varchar(100),
	resolution_minutes int,
	request_status varchar(100)  
);

#created a backup copy table for bookings

create table bookings_backup as
select *
from bookings;

#created a backup copy table for guests

create table guests_backup as
select *
from guests;

#created a backup copy table for payments

create table payments_backup as
select *
from payments;

#created a backup copy table for rooms

create table rooms_backup as
select *
from rooms;

#created a backup copy table for service_requests

create table service_requests_backup as
select *
from service_requests;


#view all data before cleaning tables

select *
from bookings_backup;

#counted rows using the bookings tables to help cleaning process fluid

select count(*)
from bookings_backup;

#checked for nulls or empty strings using bookings table

select COUNT(*)
from bookings_backup
where booking_id is null
   and guest_id is null
   and room_id is null
   and booking_date is null
   and check_in_date is null
   and check_out_date is null
   and nightly_rate_ngn is null
   and discount_pct is null;
   
   select count(*)
   from bookings_backup
   where booking_status= ''
   and booking_channel= '';
   
#trimmed unwanted spaces using booings table
#before that also turnedd of sql safe lock

select *
from bookings_backup;

set sql_safe_updates=0;

update bookings_backup
set booking_channel =trim(booking_channel);

#changed inconsistent text to proper casing
#mysql has no inbuit proper_case function so i created a custom function,
DELIMITER $$

CREATE FUNCTION proper_case(str VARCHAR(255))
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
  DECLARE result VARCHAR(255) DEFAULT '';
  DECLARE word VARCHAR(255);
  DECLARE pos INT DEFAULT 1;
  DECLARE next_space INT;

  SET str = TRIM(LOWER(str));

  WHILE pos <= CHAR_LENGTH(str) DO
    SET next_space = LOCATE(' ', str, pos);
    IF next_space = 0 THEN
      SET next_space = CHAR_LENGTH(str) + 1;
    END IF;

    SET word = SUBSTRING(str, pos, next_space - pos);
    SET result = CONCAT(result, UPPER(LEFT(word, 1)), SUBSTRING(word, 2), ' ');
    SET pos = next_space + 1;
  END WHILE;

  RETURN TRIM(result);
END$$

DELIMITER ;

update bookings_backup
set booking_channel = proper_case(booking_channel);

#created a clean table using bookings_backup

create table bookings_cleaned as
select *
from bookings_backup;

   select *
   from bookings_cleaned;
   
   
   #view all data before cleaning tables
   
   select *
   from guests_backup;
   
   #count rows using the guests tables to help cleaning process fluid
   
   select count(*)
   from guests_backup;
   
   #checked for nulls or empty strings using bookings table

select COUNT(*)
from guests_backup
where guest_id is null
   and phone is null
   and signup_date is null;
   
   select count(*)
   from guests_backup
   where first_name= ''
	   and last_name= ''
	   and email= ''
	   and city= ''
	   and customer_segment= '';
       
#trimmed unwanted spaces using booings table
#before that also turnedd of sql safe lock
 
 select *
from guests_backup;

set sql_safe_updates=0;

update guests_backup
set city =trim(city);

update guests_backup
set customer_segment =trim(customer_segment);

#change inconsistent text to proper casing

update guests_backup
set city = proper_case(city);

update guests_backup
set customer_segment = proper_case(customer_segment);

#created a clean table using guests_backup

create table guests_cleaned as
select *
from guests_backup;


 #view all data before cleaning tables
   
   select *
   from payments_backup;
   
   #count rows using the payments tables to help cleaning process fluid
   
   select count(*)
   from payments_backup;
   
   #checked for nulls or empty strings using bookings table

select COUNT(*)
from payments_backup
where payment_id is null
   and booking_id is null
   and payment_date is null
   and amount_ngn is null;
   
     select count(*)
   from payments_backup
   where payment_method= ''
	   and payment_status= '';
       
#trimmed unwanted spaces using booings table
#before that also turnedd of sql safe lock
 
 select *
from payments_backup;

set sql_safe_updates=0;

update payments_backup
set payment_method =trim(payment_method);

#change inconsistent text to proper casing

update payments_backup
set payment_method = proper_case(payment_method);

#created a clean table using guests_backup

create table payments_cleaned as
select *
from payments_backup;


 #view all data before cleaning tables
   
   select *
   from rooms_backup;
   
   #count rows using the payments tables to help cleaning process fluid
   
   select count(*)
   from rooms_backup;
   
#checked for nulls or empty strings using bookings table

select COUNT(*)
from rooms_backup
where room_id is null
   and floor_number is null
   and capacity_adults is null
   and base_rate_ngn is null;
   
     select count(*)
   from rooms_backup
   where room_type= '';
       
#trimmed unwanted spaces using booings table
#before that also turnedd of sql safe lock
 
 select *
from rooms_backup;

set sql_safe_updates=0;

update rooms_backup
set room_type =trim(room_type);

#change inconsistent text to proper casing

update rooms_backup
set room_type = proper_case(room_type);

#created a clean table using guests_backup

create table rooms_cleaned as
select *
from rooms_backup;



 #view all data before cleaning tables
   
   select *
   from service_requests_backup;
   
   #count rows using the payments tables to help cleaning process fluid
   
   select count(*)
   from service_requests_backup;
   
#checked for nulls or empty strings using bookings table

select COUNT(*)
from service_requests_backup
where request_id is null
   and booking_id is null
   and request_date is null
   and resolution_minutes is null;
   
     select count(*)
   from service_requests_backup
   where service_type= ''
   and priority= ''
   and request_status= '';
       
#trimmed unwanted spaces using booings table
#before that also turnedd of sql safe lock
 
 select *
from service_requests_backup;

set sql_safe_updates=0;

update service_requests_backup
set service_type =trim(service_type);

#change inconsistent text to proper casing

update service_requests_backup
set service_type = proper_case(service_type);

#created a clean table using guests_backup

create table service_requests_cleaned as
select *
from service_requests_backup;


#For each booking, calculated the number of nights and the expected room bill after discount. 
#Using the nightlyrate and discount in the bookings table.

select * 
from bookings_cleaned;

select 
booking_id,
check_in_date,
check_out_date,
datediff(check_out_date, check_in_date) as night_spent
from bookings_cleaned;

select 
booking_id,
check_in_date,
check_out_date,
datediff(check_out_date, check_in_date) * nightly_rate_ngn as expected_room_bill
from bookings_cleaned;

select 
booking_id,
guest_id,
room_id,
check_in_date,
check_out_date,
discount_pct,
datediff(check_out_date, check_in_date) as night_spent,
datediff(check_out_date, check_in_date) * nightly_rate_ngn as expected_room_bill,
datediff(check_out_date, check_in_date) * nightly_rate_ngn *(1- discount_pct/100) as bill_after_discount
from bookings_cleaned;


#How many bookings were completed and cancelled? 
#What is the total expected bill for completed bookings,
#and how much money was received? Count only Paid payments as money received

select *
from bookings_cleaned;

select count(*)  as total_bookings,
booking_status
from bookings_cleaned  
group by booking_status;

select  
sum(datediff(check_out_date, check_in_date) 
*nightly_rate_ngn * (1-discount_pct/100))  as total_expected_bill
from bookings_cleaned  
where booking_status= 'Completed';

select *
from payments_cleaned;

select 
sum(amount_ngn)  as total_money_received
from payments_cleaned 
where payment_status= 'Paid';

#all answers in 0ne query

select
 (select COUNT(*) from bookings_cleaned
  where booking_status = 'Completed') as completed_bookings,
  (select COUNT(*) from bookings_cleaned 
  where booking_status = 'Cancelled') as cancelled_bookings,
  (select SUM(DATEDIFF(check_out_date, check_in_date) * nightly_rate_ngn * (1 - discount_pct / 100))
     from bookings_cleaned 
     where booking_status = 'Completed') as total_expected_bill,
  (select SUM(amount_ngn) 
  from payments_cleaned 
  where payment_status = 'Paid') as total_money_received;






#Using joins, show the five guests who paid the most. 
#Include each guest name, number of paid bookings and total amount paid

select *
from guests_cleaned;

select *
from bookings_cleaned;

select *
from payments_cleaned;

select 
g.guest_id,
concat(g.first_name, '', g.last_name)  as guest_name,
count(distinct b.booking_id)  as paid_bookings,
sum(p.amount_ngn)  as total_amount_paid
from guests_cleaned  as g
inner join bookings_cleaned  as b
on g.guest_id = b.guest_id
inner join payments_cleaned as p
on b.booking_id = p.booking_id
where p.payment_status = 'paid'
group by g.guest_id, g.first_name, g.last_name
order by total_amount_paid desc
limit 5;


#Using a subquery, find completed bookings with an expected room bill 
#above the average bill for completed bookings.

select *
from bookings_cleaned;

#checked for AVG bill for completed bookings 

select 
avg(datediff(check_out_date, check_in_date) * nightly_rate_ngn)  as avg_bill_for_completed_bookings
from bookings_cleaned
where booking_status= 'completed';

#completed bookings with an expected room bill above avg.

select
booking_id,
guest_id,
room_id,
datediff(check_out_date, check_in_date) * nightly_rate_ngn  as expected_room_bill
from bookings_cleaned
where booking_status= 'completed'
and datediff(check_out_date, check_in_date) * nightly_rate_ngn >
(
select 
avg(datediff(check_out_date, check_in_date) * nightly_rate_ngn)  
from bookings_cleaned
where booking_status= 'completed'
)
order by expected_room_bill desc;


#Using an aggregate window function, show the bill for each 
#completed bookings completed booking beside the average bill for all

select *
from bookings_cleaned;

select 
booking_id,
guest_id,
booking_status,
datediff(check_out_date, check_in_date) * nightly_rate_ngn  as completed_booking_bill,
round(avg(datediff(check_out_date, check_in_date) * nightly_rate_ngn ) over(), 2) as avg_bill
from bookings_cleaned
where booking_status= 'completed';


#Using ROW_NUMBER(), number the bookings for each guest from newest to oldest. 
#Show the most recent booking for each guest

select *
from bookings_cleaned;

select *
from guests_cleaned;

select 
booking_id,
guest_id,
booking_date,
row_number() over(order by booking_date desc)  as BookingsByRowNumber,
rank() over(order by booking_date desc)  as BookingsRanking,
dense_rank() over(order by booking_date desc)  as BookingsByDenseRank
from bookings_cleaned;

#Using RANK(), rank guests by the number of completed bookings, from highest to lowest

select 
booking_id,
guest_id,
booking_date,
rank() over(order by booking_date desc)  as BookingsRanking
from bookings_cleaned;

#Using DENSE_RANK(), rank room types by the total expected bill from completed bookings.

select 
booking_id,
guest_id,
booking_date,
dense_rank() over(order by booking_date desc)  as BookingsByDenseRank
from bookings_cleaned;


#Using CASE, group completed stays as Short (1-2 nights), Medium (3-5 nights) 
#or Long (6 nights and above).How many bookings fall into each group?

select *
from bookings_cleaned;

select 
case
when datediff(check_out_date, check_in_date) <=2 then 'short'
when datediff(check_out_date, check_in_date) <=5 then 'medium'
else 'long'
end  as Length_Stay_Categories,
count(*)  as total_bookings
from bookings_cleaned
where booking_status= 'completed'
group by Length_Stay_Categories
order by total_bookings desc;


#Using a CTE, find guests with at least two completed bookings. 
#Show how many bookings each guest made and the total money received from that guest.

select *
from bookings_cleaned;

select *
from guests_cleaned;

select *
from payments_cleaned;





with guest_completed as (
  select
    guest_id,
    COUNT(*) as completed_bookings
  from bookings_cleaned
  where booking_status = 'Completed'
  group by guest_id
  having COUNT(*) >= 2
)
select
  g.guest_id,
  concat(g.first_name, ' ', g.last_name) AS guest_name,
  gc.completed_bookings,
  coalesce(sum(p.amount_ngn), 0) as total_money_received
from guest_completed gc
inner join guests_cleaned g
        on gc.guest_id = g.guest_id
left join bookings_cleaned b
       on gc.guest_id = b.guest_id
      and b.booking_status = 'Completed'
left join payments_cleaned p
       on b.booking_id = p.booking_id
      and p.payment_status = 'Paid'
group by g.guest_id, g.first_name, g.last_name, gc.completed_bookings
order by total_money_received desc;


#Which service request type takes the longest to resolve on average?
# Show the average resolution time for each service type.

select *
from service_requests_cleaned;

select avg(resolution_minutes)
from service_requests_cleaned;


select 
service_type,
count(*)  as total_requests,
round(avg(resolution_minutes), 2)  as Avg_resolution_minutes
from service_requests_cleaned
group by service_type
order by Avg_resolution_minutes desc;

#housingkeeping took the longest to resolve on an average with (120.65 min)










