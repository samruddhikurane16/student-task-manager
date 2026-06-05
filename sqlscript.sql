create database students_task_manager;

use students_task_manager;

create table students (
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_no varchar(20),
email varchar(100),
course_name varchar(50),
admission_date date
);

insert into students (
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values (
'Srushti',
'Khade',
'Female',
'9699784499',
'sru@test.com',
'python',
curdate()
);

select * from students;

insert into students (
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date
)
values (
'Samruddhii',
'Kurane',
'Female',
'9022720567',
'sam@gmail.com',
'java',
curdate()
);

insert into students (
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values (
'Samruddhi',
'Khavare',
'Female',
'9734345353',
'samk@gmail.com',
'BCA',
curdate()
);

insert into students (
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values (
'Rutika',
'Jainapure',
'Female',
'9674429640',
'rutika@test.com',
'python',
curdate()
);

insert into students (
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values (
'rohit',
'ghorpade',
'male',
'898864786',
'rohit@gmail.com',
'Python',
curdate()
);

insert into students (
first_name,
last_name,
gender,
mobile_no,
email,
course_name,
admission_date
)
values (
'Sandesh',
'Khade',
'Male',
'9922594571',
'sandesh@test.com',
'CSS',
curdate()
);

create table attendance
(
    attendance_id int primary key auto_increment,
    student_id int,
    attendance_date date,
    attendance_status varchar(20),
    foreign key (student_id)
    references students(student_id)
);

create table tasks
(
    task_id int primary key auto_increment,
    task_name varchar(200),
    task_description text,
    maximum_marks int
);

insert into tasks
(
    task_name,
    task_description,
    maximum_marks
)
values 
(
    'Python Assignment',
    'Basic Python Practice',
    100
);

create table student_tasks
(
    student_task_id int primary key auto_increment,
    student_id int,
    task_id int,
    obtained_marks int,
    submission_date date,
    foreign key (student_id)
    references students(student_id),
    foreign key (task_id)
    references tasks(task_id)
);

select * from tasks;

alter table student_tasks
add column submission_status varchar(50);

alter table student_tasks
add column remarks text;

select * from student_tasks;

create table users 
(
    user_id int primary key auto_increment,
    username varchar(100),
    password varchar(100),
    full_name varchar(200)
);

insert into users 
(
    username,
    password,
    full_name
)
values 
(
    'Samruddhi',
    'Samu_21',
    'Samruddhi Kurane'
);

select * from users;

show tables;