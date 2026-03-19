use project;

select * from customer_details;

select gender, count(gender) as count from customer_details
group by gender;

update customer_details
set gender ="unknown"
where gender = "";

set sql_safe_updates = 0;

select address from customer_details
where address = "";

select state, count(state) from customer_details
where city =""
group by state;


select city, state from customer_details
where state in ("connecticut","pennsylvania","alabama", "new york", "mississippi", "california", "texas", "illinois", "tennessee" ,  "ohio"  );



update customer_details
set city = case state
when "connecticut" then "Bridgeport"
when "pennsylvania" then "Philadelphia"
when "alabama" then "Mobile"
when "new york" then "New York City"
when "mississippi" then "Columbus"
when "california" then "Fresno"
when "texas" then "Fort Worth"
when "illinois" then "Schaumburg"
when "tennessee" then  "Knoxville"
when "ohio" then "Springfield"
end
where city="";

set sql_safe_update=0;


select city, state from customer_details
where state = "florida";

update customer_details
set city= "Miami"
where city is null;


select * from customer_details
where date_of_birth="" ;

update customer_details
set date_of_birth ="12/02/1996"
where date_of_birth = "";



select * from customer_details
where acquisition_channel="" ;

select * from customer_details
where loyalty_tier="" ;

select * from customer_details
where acquisition_channel="" ;

select * from customer_details
where total_lifetime_bookings="";


alter table customer_details
add column age int;


UPDATE customer_details
SET date_of_birth = STR_TO_DATE(date_of_birth, '%d/%m/%Y');

alter table customer_details
modify column date_of_birth date;

update customer_details
set age = timestampdiff(year, date_of_birth, curdate());




select min(age) from customer_details;
select max(age) from customer_details;

alter table customer_details
add column age_category varchar(20);

update customer_details
set age_category = case 
when age between 1 and 12 then "kid"
when age between 13 and 20 then "teenager"
when age between 21 and 30 then "young adult"
when age between 31 and 40 then "adult"
when age between 41 and 50 then "middle age"
when age between 51 and 65 then "seniors"
end;


ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN FIRST_NAME VARCHAR(50);

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN LAST_NAME VARCHAR(50);

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN GENDER VARCHAR(50);

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN ADDRESS VARCHAR(50);

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN CITY VARCHAR(50);

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN STATE VARCHAR(50);

UPDATE CUSTOMER_DETAILS
SET MOBILE_NUMBER= replace(MOBILE_NUMBER,"-","");


ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN MOBILE_NUMBER BIGINT;

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN ACQUISITION_CHANNEL VARCHAR(50);

ALTER TABLE CUSTOMER_DETAILS
MODIFY COLUMN LOYALTY_TIER VARCHAR(50);
