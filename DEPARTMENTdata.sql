create table department(
    id int primary key,
    name varchar,
    building varchar
);

create table professor(
    id int primary key,
    name varchar,
    specialty varchar,
    phone varchar,
    department_id int
);

insert into department values
(1, 'Computer Science', 'Tech Hall'),
(2, 'Biology', 'Science Center'),
(3, 'Physics', 'Newton Building'),
(4, 'Mathematics', 'Math Tower'),
(5, 'Economics', 'Business Block');

insert into professor values
(1, 'Dr. Smith', 'AI', '888-1111', 1),
(2, 'Dr. Lee', 'Genetics', '888-2222', 2),
(3, 'Dr. Brown', 'Quantum Physics', '888-3333', 3),
(4, 'Dr. Green', 'Algebra', '888-4444', 4),
(5, 'Dr. White', 'Microeconomics', '888-5555', 15),
(6, 'Dr. Black', 'AI', '888-6666', 1),
(7, 'Dr. Grey', 'Genetics', '888-7777', 12);

select * from department;
select * from professor;

drop table professor;

select * from department as d
inner join professor as p
on d.id = p.department_id;

select * from department as d
left join professor as p
on d.id = p.department_id;

select * from department as d
right join professor as p
on d.id = p.department_id;

select * from department as d
full join professor as p
on d.id = p.department_id;