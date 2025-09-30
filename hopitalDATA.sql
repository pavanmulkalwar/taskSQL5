create table hospital(
    id int primary key,
    name varchar(20),
    address varchar(50)
);

create table patient(
    id int primary key,
    name varchar(20),
    address varchar(50),
    phone varchar(15),
    disease varchar(20),
    hospital_id int
     
);

insert into hospital values
(1, 'City Hospital', '123 Main St'),
(2, 'General Hospital', '456 Elm St'),
(3, 'Mercy Hospital', '789 Oak St'),
(4, 'Saint Mary Hospital', '101 Pine St'),
(5, 'County Hospital', '202 Maple St'),
(6, 'Central Hospital', '303 Birch St'),
(7, 'Community Hospital', '404 Cedar St'),
(8, 'Regional Hospital', '505 Walnut St'),
(9, 'University Hospital', '606 Chestnut St'),
(10, 'Memorial Hospital', '707 Spruce St');


insert into patient values
(1, 'John Doe', '111 First St', '555-1234', 'Flu', 1),
(2, 'Jane Smith', '222 Second St', '555-5678', 'Cold', 2),
(3, 'Alice Johnson', '333 Third St', '555-8765', 'Allergy', 3),
(4, 'Bob Brown', '444 Fourth St', '555-4321', 'Asthma', 4),
(5, 'Charlie Davis', '555 Fifth St', '555-6789', 'Diabetes', 5),
(6, 'Diana Evans', '666 Sixth St', '555-9876', 'Hypertension', 6),
(7, 'Frank Green', '777 Seventh St', '555-5432', 'Arthritis', 7),
(8, 'Grace Harris', '888 Eighth St', '555-2109', 'Migraine', 8),
(9, 'Hank Wilson', '999 Ninth St', '555-6543', 'Depression', 9),
(10, 'Ivy Lee', '1010 Tenth St', '555-3210', 'Anxiety', 10),
(11, 'Jack White', '1111 Eleventh St', '555-7890', 'Flu', 11),
(12, 'Kathy Black', '1212 Twelfth St', '555-0987', 'Cold', 2),
(13, 'Larry King', '1313 Thirteenth St', '555-4567', 'Allergy', 3),
(14, 'Mona Scott', '1414 Fourteenth St', '555-7654', 'Asthma', 14),
(15, 'Nina Young', '1515 Fifteenth St', '555-2345', 'Diabetes', 5);


select * from hospital;
select * from patient;

drop table patient;


select * from hospital as h
inner join patient as p
on h.id = p.hospital_id;    


select * from patient as p
inner join hospital as h
on p.hospital_id = h.id;


select * from hospital as h 
left join patient as p 
on h.id = p.hospital_id;  

select * from hospital as h 
right join patient as p 
on h.id = p.hospital_id; 


select * from hospital as h 
FULL join patient as p 
on h.id = p.hospital_id; 