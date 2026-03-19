select * from travel_booking;

update travel_booking
set booking_time= str_to_date(booking_time,"%d/%m/%Y");

alter table travel_booking
modify column booking_time date;

alter table travel_booking
modify column booking_source varchar(20);

alter table travel_booking
modify column revenue decimal(10,2);

alter table travel_booking
modify column taxes_gst decimal(10,2);
alter table travel_booking
modify column Platform_Service_Fee decimal(10,2);

alter table travel_booking
modify column market_spend decimal(10,2);


alter table travel_booking
add column profit decimal (10,2);


update travel_booking
set profit = revenue - taxes_gst - platform_service_fee - market_spend;



select sum(profit) as profit from travel_booking;