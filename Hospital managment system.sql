create table departments(
dept_id INT primary key,
dept_name VARCHAR(100) not null
);

create table doctors(
doctor_id INT primary key,
doctor_name varchar(100) not null,
specilization VARCHAR (100) not NULL,
dep_id INT,
license_no VARCHAR(20) UNIQUE NOT NULL, 
salary NUMERIC(10,2) CHECK (salary>0),
foreign key (dep_id) references departments(dept_id)

);

create table patients (
patient_id INT PRIMARY KEY,
pataint_name VARCHAR(50) NOT NULL,
gender CHAR(1) CHECK(gender IN('M','F')) NOT NULL,
dob DATE,
city VARCHAR(50) NOT NULL
);

create table appointments (
appointment_id INT PRIMARY KEY,
patient_id INT,
doctor_id INT,
appoitment_date DATE NOT NULL,
diagnosis VARCHAR(100),
FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
 FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    total_amount DECIMAL(10,2) CHECK (total_amount >= 0),
    payment_status VARCHAR(20) CHECK (payment_status IN ('Paid','Pending')),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);


INSERT INTO Departments VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopedics'),
(4, 'Pediatrics');

INSERT INTO Doctors VALUES
(101, 'Dr. A Sharma', 'Cardiologist', 1, 'LIC001', 120000),
(102, 'Dr. B Khan', 'Neurologist', 2, 'LIC002', 150000),
(103, 'Dr. C Gupta', 'Orthopedic', 3, 'LIC003', 100000),
(104, 'Dr. D Singh', 'Pediatrician', 4, 'LIC004', 90000);

INSERT INTO Patients VALUES
(201, 'Ravi Kumar', 'M', '1990-05-12', 'Bhopal'),
(202, 'Neha Verma', 'F', '1985-07-20', 'Indore'),
(203, 'Aman Jain', 'M', '2000-02-10', 'Bhopal'),
(204, 'Priya Das', 'F', '1995-12-25', 'Delhi');

INSERT INTO Appointments VALUES
(301, 201, 101, '2025-08-01', 'Heart Checkup'),
(302, 202, 102, '2025-08-03', 'Migraine'),
(303, 203, 103, '2025-08-05', 'Fracture'),
(304, 204, 104, '2025-08-07', 'Fever');

INSERT INTO billing VALUES
(401, 201, 301, 5000, 'Paid'),
(402, 202, 302, 8000, 'Pending'),
(403, 203, 303, 4500, 'Paid'),
(404, 204, 304, 2000, 'Pending');

-- to show billing table
select* from billing;
-- to show billing table
select* from departments;
-- to show departments table
select* from doctors;
-- to show patients table
select* from patients;

--Insert a new department named "Dermatology" with DeptID = 5" with DeptID = 5

insert into departments(dept_id,dept_name)
values (5,'Dermatology');

--Update Dr. A Sharma’s salary to700000.

update doctors
set salary = 700000
where doctor_name = 'Dr. A Sharma';

--Delete the patient whose name is 'Aman Jain'.


DELETE FROM Patients WHERE patient_id = 204;

--Clauses & Operators

--Find patients from Bhopal.

select count(*) from patients
where city = 'Bhopal';

--List doctors under the salary between 75,000 to 90,000.

select doctor_name , salary from doctors
where salary between 20000 and 900000;

--Find patients whose name starts with 'N'.

select patient_name from patients
where patient_name like 'N%';

--Show patients not from Delhi.

select patient_name,city from patients
where city not IN('Delhi');

--List appointments after 5th August 2025.

select count(*) from appointments
where appointment_date > '2025-05-8';


--Aggregation Functions
--Count total doctors.

select * from doctors;
select count(doctor_name) as total_doctor from doctors;

--Find average doctor salary.

select round(avg(salary),2) as doctor_avg_salary from doctors;


--Show maximum billing amount.

select*from billing;
select max(total_amount) as max_billing_amount from billing;


--Find total billing revenue collected.

select sum(total_amount) as total_revenue from billing;


--Count patients city-wise

select patient_name, count(*)from patients
group by patient_name;


--find the doctor in cardiology and erning more than 10000


select*from doctors;

select specilization , salary, doctor_name from doctors
where  = 'Cardiologist' and salary > 10000;


--find doctors in 'Neurology' or earning less than 150000
 
select * from doctors
where specilization = 'Neurology' or salary <=150000.00;

--find patients in cities in (delhi , bhopal , indor) as well as ('chenai and kolkata')

select * from patients
where city IN ('Delhi' , 'Bhopal' , 'Indore');

select*from patients
where city 	NOT IN ('Chenai','Kolkata');






