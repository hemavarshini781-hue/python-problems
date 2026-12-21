create database Products;
use Products;
create table Products(id INT,ProductName Varchar(20),category VARCHAR(20),Price INT,Stock INT,Rating float,discount INT);
insert  into Products values
(101,"Samsung phone","Electronics",25000,15,4.5,10),
(102,"Nike Shoes","Fashion",3500,25,4.2,15),
(103,"Apple iPhone","Electronics",75000,8,4.8,Null),
(104,"Puma T-Shirt","Fashion",1200,40,3.9,20),
(105,"Dell Laptop","Electronics",55000,5,4.6,5),
(106,"Wooden Chair","Furniture",4500,12,4.1,Null),
(107,"Samsung TV","Electronics",42000,0,4.3,12),
(108,"Office Table","Furniture",8500,10,4.0,8),
(109,"Adidas Shoes","Fashion",5000,18,4.7,10),
(110,"HP Laptop","Electronics",48000,7,4.4,Null);
select ProductName,Price,Rating from Products where category in("Electronics" ,"Fashion") and Price between 30000 and 60000 and Rating>4.2 and Stock>0 order by rating  Desc;
select ProductName,Price from Products where category !="Furniture" order by Price Desc limit 3; 
select min(Price) as minPrize,max(Price) as maxPrize,avg(Price) as averagePrice,sum(Stock)as sum  from Products where Stock!=Null;
select *from Products where ProductName="S%" or ProductName="%Laptop" and stock>0; 
set sql_safe_updates=0;
update Products set Price=Price*0.1 where category="Electronics" and rating>4.4 and (discount=Null or discount<0.1); 
delete from Products where Stock=0 or (Rating<4.0 and Price<1500); 
create database Patients;
use Patients;
create table Patients(id INT,PatientName VARCHAR(20),Age INT,Disease VARCHAR(20),BillAmount int,Status VARCHAR(20),DischargeDate Datetime Default Current_Timestamp);
insert into Patients values
(201,"Arun",25,"Fever",5000,"Paid",'2026-12-10'),
(202,"Priya",45,"Diabetes",25000,"Pending",Null),
(203,"Karthick",60,"Heart Disease",85000,"Pending",Null),
(204,"Divya",32,"Fever",4500,"Paid",'2026-12-12'),
(205,"Ravi",55,"Diabetes",35000,"Paid",'2026-12-14'),
(206,"Meena",28,"Ashtma",12000,"Pending",Null),
(207,"Suresh",65,"Heart Disease",95000,"Paid",'2026-12-15'),
(208,"Kavya",19,"Fever",3000,"Pending",Null),
(209,"Rajesh",48,"Ashtma",18000,"Paid",'2026-12-16'),
(210,"Anitha",38,"Diabetes",28000,"Pending",Null);
select *from Patients where age between 25 and 60 and Disease in("Diabetes","Ashtma") and Status="Pending" and DischargeDate=Null; 
select PatientName as Patient,Billamount as Outstanding_Amount from Patients order by Billamount ASC limit 3;
select sum(Billamount) as Total,avg(Billamount) as Average ,max(Billamount) as Highest,count(*) from Patients where Status="Pending" and DischargeDate!=Null; 
select *from patients where PatientName="%_a" and Disease in ("Fever","Ashtma") order by age DESC;
Set sql_safe_updates=0 ;
Update Patients Set Billamount=Billamount*0.15 where age>=60 or (Status="Pending" and DischargeDate is Null); 
insert into Patients values(211,"Nandhini",42,"Diabetes",32000,"Pending",Null); 
select *from Patients where Status="Pending"  order by Billamount Desc; 
create database FoodOrders;
use FoodOrders;
create table FoodOrders(id INT,CustomerName VARCHAR(20),Restaurant VARCHAR(20),Amount INT,DeliveryFee INT,Status VARCHAR(10),Rating float);
insert into FoodOrders values
(301,"Arun","Pizza Hub",850,40,"Delievered",4.5),
(302,"Priya","Burger King",450,30,"Delievered",4.2),
(303,"Kavin","Spice Kitchen",1200,50,"Cancelled",Null),
(304,"Divya","Pizza Hub",950,40,"Delievered",4.8),
(305,"Ravi","Royal Biryani",650,35,"Pending",Null),
(306,"Meena","Burger King",300,25,"Delievered",3.8),
(307,"Suresh","Spice Kitchen",1500,60,"Delievered",4.9),
(308,"Kavya","Royal Biryani",750,35,"Cancelled",Null),
(309,"Rajesh","Pizza hub",1800,70,"Delievered",4.7),
(310,"Anitha","Spice Kitchen",550,30,"Pending",Null);
select *from FoodOrders where Amount Between 500 and 1500 and Status="Deleivered" and Rating>=4.5 and Restaurant!="Burger King"; 
select CustomerName,Restaurant,(Amount+DeliveryFee) as Total_Payable from FoodOrders order by Total_Payable DESC; 
select sum(Amount+DeliveryFee) as TotalRevenue,avg(Amount+DeliveryFee) as Average,Max(Amount),Count(*) from FoodOrders where Status="Delievered"and  Restaurant in("Pizza Hub","Spice Kitchen");
select *from FoodOrders where CustomerName="P%" and CustomerName="%Kitchen" and rating is not Null and DeliveryFee>30  order by rating DESC;  
select *from FoodOrders where CustomerName like "P%" and CustomerName like"%Kitchen" and rating is not Null and DeliveryFee>30  order by rating ASC;  
Set sql_safe_updates=0;
update FoodOrders Set DeliveryFee=0 where Amount>1000 and rating>4.5; 
delete from FoodOrders where Status="Cancelled" and rating is Null and Amount>1000; 
create database MovieBookings;
use MovieBookings;
create table MovieBookings(BookingID int,MovieName VARCHAR(20),Genre VARCHAR(20),Tickets INT,TicketPrice INT,PaymentMode VARCHAR(20),Status VARCHAR(20),Rating INT); 
INSERT INTO MovieBookings VALUES
(401, 'Leo', 'Action', 4, 250, 'UPI', 'Confirmed', 4.5),
(402, 'Jailer', 'Action', 2, 300, 'Card', 'Confirmed', 4.7),
(403, 'Good Night', 'Comedy', 3, 180, 'Cash', 'Cancelled', NULL),
(404, 'Vikram', 'Action', 5, 280, 'UPI', 'Confirmed', 4.9),
(405, 'Love Today', 'Romance', 2, 200, 'UPI', 'Pending', NULL),
(406, 'Doctor', 'Comedy', 6, 220, 'Card', 'Confirmed', 4.3),
(407, 'Master', 'Action', 1, 250, 'Cash', 'Confirmed', 4.1),
(408, 'Dada', 'Romance', 4, 190, 'Card', 'Pending', NULL),
(409, 'Don', 'Comedy', 3, 210, 'UPI', 'Confirmed', 4.2),
(410, 'Kaithi', 'Thriller', 5, 260, 'UPI', 'Confirmed', 4.8);
select *from MovieBookings where Status="Confirmed" and Tickets between 2 and 5 and TicketPrice>200 and PaymentMode!="Cash"; 
select MovieName,Tickets,TicketPrice,sum(TicketPrice) as TotalAmount from MovieBookings where Status="Confirmed" group by MovieName,Tickets,TicketPrice  order by TotalAmount  desc; 
select *from MovieBookings where (MovieName like "%a" or char_length(MovieName)=3)and Rating!=Null and Genre!="Romance" order by rating Desc; 
set sql_safe_updates=0;
Update MovieBookings Set TicketPrice=TicketPrice*0.2 where Status="Confirmed" and Tickets>4 and PaymentMode="UPI" and Rating>4.5;
insert into MovieBookings values(411,"Amaran","Action",3,280,"UPI","Pending",Null);
select *from MovieBookings where Status ="Confirmed"and (Tickets*TicketPrice)>500;