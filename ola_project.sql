create database OLA_Proj;
use OLA_Proj;
show tables;
select * from  bookings_ola;
desc  bookings_ola;
-- Question ON Project

-- Q.1   Retrive the all success booking
create view Successful_Booking as
select * from bookings_ola
where Booking_Status='Success';

-- short cut Ans
select * from Successful_Booking ;

-- Q.2   Find the average ride distance for each vehicale type
-- create view  Average_distance_for_rach_vehical AS
   SELECT Vehical_Type,
       AVG(Ride_Distance) AS avg_distance
FROM bookings_ola
GROUP BY Vehical_Type;

-- select * from Average_distance_for rach vehical;

-- --Q.3 Get the total number of canceled rides
create view  canceled_rides_by_customers as
select  count(*) from bookings_ola
where  Booking_Status='Canceled by Customer';

-- get the total number of canceled rides
select * from canceled_rides_by_customers;

-- Q.4   List the top  5 customers who booked the highst number of rides
 create view TOP_5_Customers as
select Customer_ID ,count(Booking_ID) as total_rides  from  bookings_ola
group by Customer_ID
order by total_rides DESC limit 5;

-- list the top  5 customers who booked the highst number of rides
select * from  TOP_5_Customers;


-- Q .5  Get the number of rides canceled by drivers due to personal and car-related issue
create view Canceled_Rides_by_Driver_P_C_Issues as
select count(*) from bookings_ola
where Canceled_Rides_by_Driver='Personal and car related issue';

-- get the number of rides canceled by drivers due to personal and car-related issue
select * from Canceled_Rides_by_Driver_P_C_Issues;

-- Q.6  Find the maximum and minimum driver for prime sedan booking
CREATE VIEW maximum_and_minimum_driver_FOR_Prime_sedan as
select MAX(Driver_Ratings) as max_rating,
MIN(Driver_Ratings) as min_rating  from bookings_ola
where Vehicle_Type='Prime_Sedan';

select * from  maximum_and_minimum_driver_FOR_Prime_sedan;


-- Q.7  Retrieve all rides where paymnet was made using upi
create view upi_method as
SELECT * from bookings_ola
where Payment_Method='UPI';
-- or ans
select * from upi_method;

-- Q.8 Find  the average customer rating per vehicle  type:
create view average_customer_rating_per_vehicle_type as
 select Vehicle_Type, avg(Customer_Rating) as avg_customer_rating
 from bookings_ola
 group by  Vehicle_Type;
 
 select * from average_customer_rating_per_vehicle_type;

 

-- Q.9  Calculate the total booking value of rides completed successfully 
create view  total_booking_value_rides_completed_successfully as
select sum(Booking_Value) as total_successful_value from bookings_ola
where Booking_Status  ='success';

select * from total_booking_value_rides_completed_successfully;


-- Q.10   List all incomplete rides along with the reason:
CREATE VIEW Incomplete_Rides_WITH_REASON AS
select Booking_ID, Incomplete_Rides_Reason from bookings_ola
where Incomplete_Rides='Yes';
-- or
select * from Incomplete_Rides_WITH_REASON ;



-- VIEW THROW  SEE THE RESULT

-- Q.1  .Retrive the all success booking
			select * from Successful_Booking ;
            
-- Q.2. Find the average ride distance for each vehicale type

-- Q.3. Get the total number of canceled rides
		select * from canceled_rides_by_customers;

-- Q.4. List the top  5 customers who booked the highst number of rides
		select * from  TOP_5_Customers;

-- Q.5   Get the number of rides canceled by drivers due to personal and car-related issue
			select * from Canceled_Rides_by_Driver_P_C_Issues;
            
-- Q.6   Find the maximum and minimum driver for prime sedan booking
		select * from  maximum_and_minimum_driver_FOR_Prime_sedan;
		


-- Q.7   Retrieve all rides where paymnet was made using upi
		select * from upi_method;

-- Q.8   Find  the average customer rating per vehicle  type:
		 select * from average_customer_rating_per_vehicle_type;

-- Q.9.  Calculate the total booking value of rides completed successfully

		select * from total_booking_value_rides_completed_successfully;

-- Q.10. List all incomplete rides along with the reason:
		select * from Incomplete_Rides_WITH_REASON ;
		









