DROP DATABASE IF EXISTS apartment_management;
CREATE DATABASE apartment_management DEFAULT CHARACTER SET latin1 COLLATE latin1_general_cs ;
USE apartment_management;

CREATE TABLE Employee (
    staff_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(20),
    role VARCHAR(50) NOT NULL,
    hire_date DATE NOT NULL,
    manager_id INT,
    management_type VARCHAR(50),
    PRIMARY KEY (staff_id),
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id) REFERENCES Employee(staff_id));
        
CREATE TABLE Employee_Email (
    staff_id INT NOT NULL,
    email VARCHAR(100) NOT NULL,
    PRIMARY KEY (staff_id, email),
    CONSTRAINT fk_employee_email_staff
        FOREIGN KEY (staff_id) REFERENCES Employee(staff_id));


CREATE TABLE Tenant (
	tenant_id INT NOT NULL, 
	first_name VARCHAR(50) NOT NULL, 
	last_name VARCHAR(50) NOT NULL, 
	phone VARCHAR(30), 
	email VARCHAR(50), 
	date_of_birth DATE,
	PRIMARY KEY (tenant_id));

CREATE TABLE Apartment (
    apartment_id INT NOT NULL,
    unit_number VARCHAR(10) NOT NULL UNIQUE,
    floor_number INT NOT NULL,
    number_of_bedrooms INT NOT NULL,
    number_of_bathrooms DECIMAL(2,1) NOT NULL,
    monthly_rent DECIMAL(10, 2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    PRIMARY KEY (apartment_id),
    CONSTRAINT ck_apartment_bedrooms
        CHECK (number_of_bedrooms >= 0),
    CONSTRAINT ck_apartment_bathrooms
        CHECK (number_of_bathrooms > 0));

    
CREATE TABLE Lease (
    lease_id INT NOT NULL,
    tenant_id INT NOT NULL,
    apartment_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    security_deposit DECIMAL(10,2) NOT NULL,
    monthly_rent DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (lease_id),
    CONSTRAINT fk_lease_tenant
        FOREIGN KEY (tenant_id) REFERENCES Tenant(tenant_id),
    CONSTRAINT fk_lease_apartment
        FOREIGN KEY (apartment_id) REFERENCES Apartment(apartment_id),
    CONSTRAINT ck_lease_deposit
        CHECK (security_deposit >= 0),
    CONSTRAINT ck_lease_rent
        CHECK (monthly_rent > 0),
    CONSTRAINT ck_lease_dates
        CHECK (end_date > start_date));


CREATE TABLE Payment (
    lease_id INT NOT NULL,
    payment_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    PRIMARY KEY (lease_id, payment_id),
    CONSTRAINT fk_payment_lease
        FOREIGN KEY (lease_id) REFERENCES Lease(lease_id),
    CONSTRAINT ck_payment_amount
        CHECK (amount > 0)
);

CREATE TABLE Maintenance_Request (
	request_id INT NOT NULL, 
	request_date DATE NOT NULL, 
	description VARCHAR(50) NOT NULL, 
	status VARCHAR(15) NOT NULL, 
	completion_date DATE,
	staff_id INT,
	PRIMARY KEY (request_id),
	CONSTRAINT fk_request_staff
		FOREIGN KEY (staff_id) REFERENCES Employee(staff_id),
	CONSTRAINT ck_request_dates
		CHECK (completion_date IS NULL OR completion_date >= request_date));
        
CREATE TABLE Needs (
    apartment_id INT NOT NULL,
    request_id INT NOT NULL,
    PRIMARY KEY (apartment_id, request_id),
    CONSTRAINT fk_needs_apartment
        FOREIGN KEY (apartment_id) REFERENCES Apartment(apartment_id),
    CONSTRAINT fk_needs_request
        FOREIGN KEY (request_id) REFERENCES Maintenance_Request(request_id));
        
CREATE TABLE Makes (
    tenant_id INT NOT NULL,
    request_id INT NOT NULL,
    PRIMARY KEY (tenant_id, request_id),
    CONSTRAINT fk_makes_tenant
        FOREIGN KEY (tenant_id) REFERENCES Tenant(tenant_id),
    CONSTRAINT fk_makes_request
        FOREIGN KEY (request_id) REFERENCES Maintenance_Request(request_id)
);

INSERT INTO Employee VALUES
(1,'John','Smith','616-111-0001','Manager','2020-01-01',NULL,NULL),
(2,'Sara','Lopez','616-111-0002','Technician','2021-05-10',1,'Direct'),
(3,'Mike','Taylor','616-111-0003','Technician','2022-03-12',1,'Direct'),
(4,'Anna','Brown','616-111-0004','Assistant','2023-02-15',1,'Support'),
(5,'Chris','White','616-111-0005','Technician','2022-07-22',1,'Direct'),
(6,'Luis','Garcia','616-111-0006','Technician','2023-01-05',2,'Indirect'),
(7,'Emma','Davis','616-111-0007','Assistant','2023-06-11',1,'Support'),
(8,'Noah','Wilson','616-111-0008','Technician','2024-01-20',3,'Indirect'),
(9,'Olivia','Martinez','616-111-0009','Technician','2024-02-14',2,'Indirect'),
(10,'Ethan','Clark','616-111-0010','Assistant','2024-03-18',1,'Support');

INSERT INTO Employee_Email VALUES
(1,'john@apt.com'),(1,'john.work@apt.com'),
(2,'sara@apt.com'),(2,'slopez@apt.com'),
(3,'mike@apt.com'),(3,'mtaylor@apt.com'),
(4,'anna@apt.com'),(4,'abrown@apt.com'),
(5,'chris@apt.com'),(5,'cwhite@apt.com'),
(6,'luis@apt.com'),(6,'lgarcia@apt.com'),
(7,'emma@apt.com'),(7,'edavis@apt.com'),
(8,'noah@apt.com'),(8,'nwilson@apt.com'),
(9,'olivia@apt.com'),(9,'omartinez@apt.com'),
(10,'ethan@apt.com'),(10,'eclark@apt.com');

INSERT INTO Tenant VALUES
(1,'Joe','Neymar','269-200-0001','jose@email.com','2002-05-10'),
(2,'Maria','Lopez','269-200-0002','maria@email.com','1999-11-22'),
(3,'David','Smith','616-200-0003','david@email.com','1995-03-15'),
(4,'Laura','Hill','616-200-0004','laura@email.com','1997-08-09'),
(5,'Kevin','Scott','616-200-0005','kevin@email.com','1993-12-01'),
(6,'Nina','Green','616-200-0006','nina@email.com','2000-04-17'),
(7,'Ryan','King','616-200-0007','ryan@email.com','1996-06-25'),
(8,'Sophia','Young','616-200-0008','sophia@email.com','1998-10-30'),
(9,'Liam','Hall','616-200-0009','liam@email.com','1994-09-14'),
(10,'Chloe','Allen','616-200-0010','chloe@email.com','2001-07-12'),
(11,'Ian','Wright','616-200-0011','zoe@email.com','2002-02-03'),
(12,'Lucas','Perez','616-200-0012','lucas@email.com','1995-11-20'),
(13,'Mia','Torres','616-200-0013','mia@email.com','1999-01-08'),
(14,'Evan','Flores','616-200-0014','evan@email.com','1996-05-21'),
(15,'Ava','Morris','616-200-0015','ava@email.com','2000-12-12'),
(16,'Jack','Rivera','616-200-0016','jack@email.com','1993-04-04'),
(17,'Ella','Cook','616-200-0017','ella@email.com','1997-07-07'),
(18,'Henry','Morgan','616-200-0018','henry@email.com','1992-09-19'),
(19,'Lily','Bell','616-200-0019','lily@email.com','2001-06-06'),
(20,'Owen','Ward','616-200-0020','owen@email.com','1998-03-30');

INSERT INTO Apartment VALUES
(1,'A101',1,2,1.5,2000,'Occupied'),
(2,'A102',1,1,1.0,1000,'Available'),
(3,'A103',1,3,2.0,3000,'Occupied'),
(4,'B201',2,2,1.0,2000,'Occupied'),
(5,'B202',2,1,1.5,1000,'Available'),
(6,'B203',2,2,2.0,3000,'Occupied'),
(7,'C301',3,3,2.5,3000,'Occupied'),
(8,'C302',3,2,1.0,2000,'Available'),
(9,'C303',3,1,1.0,1000,'Occupied'),
(10,'D401',4,2,2.0,3000,'Occupied'),
(11,'D402',4,1,1.0,1000,'Available'),
(12,'D403',4,2,1.0,2000,'Occupied'),
(13,'E501',5,3,2.0,3000,'Occupied'),
(14,'E502',5,1,1.5,1000,'Available'),
(15,'E503',5,2,1.0,2000,'Occupied'),
(16,'F601',6,3,2.0,3000,'Occupied'),
(17,'F602',6,2,1.0,2000,'Available'),
(18,'F603',6,1,1.5,1000,'Occupied'),
(19,'G701',7,2,2.0,3000,'Occupied'),
(20,'G702',7,1,1.0,1000,'Available');


INSERT INTO Lease VALUES
(1,1,1,'2025-01-01','2025-12-31',1000,2000),
(2,2,3,'2025-02-01','2026-01-31',1200,3000),
(3,3,4,'2025-03-01','2026-02-28',900,2000),
(4,4,6,'2025-01-15','2025-12-15',950,3000),
(5,5,7,'2025-02-10','2026-02-09',1300,3000),
(6,6,9,'2025-03-05','2026-03-04',800,1000),
(7,7,10,'2025-04-01','2026-03-31',1100,3000),
(8,8,12,'2025-05-01','2026-04-30',900,2000),
(9,9,13,'2025-06-01','2026-05-31',1500,3000),
(10,10,15,'2025-07-01','2026-06-30',1000,2000),
(11,11,16,'2025-01-01','2025-12-31',1400,3000),
(12,12,18,'2025-02-01','2026-01-31',950,1000),
(13,13,19,'2025-03-01','2026-02-28',1200,3000),
(14,14,1,'2024-01-01','2024-12-31',1000,2000),
(15,15,3,'2024-02-01','2025-01-31',1200,3000),
(16,16,4,'2024-03-01','2025-02-28',900,2000),
(17,17,6,'2024-01-15','2024-12-15',950,3000),
(18,18,7,'2024-02-10','2025-02-09',1300,3000),
(19,19,9,'2024-03-05','2025-03-04',800,1000),
(20,20,10,'2024-04-01','2025-03-31',1100,3000);


INSERT INTO Maintenance_Request
(request_id, request_date, description, status, completion_date, staff_id)
VALUES
(1, '2025-03-01', 'Leaky faucet', 'Completed', '2025-03-03', 2),
(2, '2025-03-02', 'Broken heater', 'Open', NULL, 3),
(3, '2025-03-03', 'Clogged drain', 'Completed', '2025-03-04', 2),
(4, '2025-03-04', 'Light not working', 'Open', NULL, 4),
(5, '2025-03-05', 'AC issue', 'Completed', '2025-03-07', 5),
(6, '2025-03-06', 'Door lock broken', 'Open', NULL, 2),
(7, '2025-03-07', 'Window crack', 'Completed', '2025-03-08', 3),
(8, '2025-03-08', 'Toilet leak', 'Open', NULL, 5),
(9, '2025-03-09', 'Noise complaint', 'Open', NULL, 4),
(10, '2025-03-10', 'Paint peeling', 'Completed', '2025-03-12', 2),
(11, '2025-03-11', 'Water pressure low', 'Open', NULL, 3),
(12, '2025-03-12', 'Garage door stuck', 'Completed', '2025-03-14', 5),
(13, '2025-03-13', 'Mold issue', 'Open', NULL, 2),
(14, '2025-03-14', 'Broken tiles', 'Completed', '2025-03-16', 4),
(15, '2025-03-15', 'Dishwasher broken', 'Open', NULL, 3),
(16, '2025-03-16', 'Fridge issue', 'Completed', '2025-03-18', 5),
(17, '2025-03-17', 'Ceiling leak', 'Open', NULL, 2),
(18, '2025-03-18', 'Outlet not working', 'Completed', '2025-03-19', 4),
(19, '2025-03-19', 'Door hinge broken', 'Open', NULL, 3),
(20, '2025-03-20', 'Fan not spinning', 'Completed', '2025-03-21', 2);

INSERT INTO Needs VALUES
(1,1),(3,2),(4,3),(6,4),(7,5),(9,6),(10,7),(12,8),(13,9),(15,10),
(16,11),(18,12),(19,13),(1,14),(3,15),(4,16),(6,17),(7,18),(9,19),(10,20);

INSERT INTO Makes VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),
(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);

INSERT INTO Payment VALUES
(1,1,'2025-01-05',2000,'Card'),
(1,2,'2025-02-05',2000,'Card'),
(2,1,'2025-02-03',3000,'Cash'),
(3,1,'2025-03-05',2000,'Transfer'),
(4,1,'2025-01-20',3000,'Card'),
(5,1,'2025-02-15',3000,'Cash'),
(6,1,'2025-03-10',1000,'Transfer'),
(7,1,'2025-04-05',3000,'Card'),
(8,1,'2025-05-05',2000,'Cash'),
(9,1,'2025-06-05',3000,'Transfer'),
(10,1,'2025-07-05',2000,'Card'),
(11,1,'2025-01-05',3000,'Cash'),
(12,1,'2025-02-05',1000,'Transfer'),
(13,1,'2025-03-05',3000,'Card'),
(14,1,'2024-01-05',2000,'Cash'),
(15,1,'2024-02-05',3000,'Transfer'),
(16,1,'2024-03-05',2000,'Card'),
(17,1,'2024-01-20',3000,'Cash'),
(18,1,'2024-02-15',3000,'Transfer'),
(19,1,'2024-03-10',1000,'Card');


#Select All table queries
#
SELECT * FROM Employee;

SELECT * FROM Payment;

SELECT * FROM Maintenance_Request;

SELECT * FROM Lease;

SELECT * FROM Employee_email;

SELECT * FROM Tenant;

SELECT * FROM Apartment;

#Queries
#
#A join involving at least four relations
SELECT
	t.first_name,
    t.last_name,
    a.unit_number,
    l.lease_id,
    p.amount
FROM Tenant t
JOIN Lease l ON t. tenant_id = l.tenant_id
JOIN Apartment a ON l.apartment_id = a.apartment_id
JOIN Payment p ON l.lease_id = p.lease_id;

#A self-join
SELECT
	e.first_name AS employee,
    m.first_name AS manager
FROM Employee e 
LEFT JOIN Employee m
	ON e.manager_id = m.staff_id;
    
#Union, intersect, and/or minus
SELECT first_name FROM Tenant
UNION 
SELECT first_name FROM Employee;

#sum, avg, max, and/or min
SELECT
	lease_id,
    SUM(amount) AS total_paid,
    AVG(amount) AS avg_payment,
    MAX(amount) AS max_payment,
    MIN(amount) AS min_payment
FROM Payment
GROUP BY lease_id;

#Group by, having, and order by all appearing in the same query
SELECT
	lease_id,
    COUNT(payment_id) AS num_payments,
    SUM(amount) AS total_paid
FROM Payment
GROUP BY lease_id
HAVING SUM(amount) > 2000
ORDER BY total_paid DESC;

#a correlated subquery
SELECT t.tenant_id, t.first_name, t.last_name
FROM Tenant t
WHERE EXISTS (
	SELECT 1
    FROM Makes mk
    WHERE mk.tenant_id = t.tenant_id
);

# a non-correlated subquery
SELECT first_name, last_name
FROM Tenant
WHERE tenant_id IN (
	SELECT tenant_id
    FROM Lease
    WHERE monthly_rent > (
		SELECT AVG(monthly_rent) FROM Lease
	)
);

#an outer join query
SELECT
	a.apartment_id,
    a.unit_number,
    l.lease_id
FROM Apartment a
LEFT JOIN Lease l
	ON a.apartment_id = l.apartment_id;
    
#integrity constraint checks
#This should fail because tenant_id 1 already exists.
#1 
INSERT INTO Tenant
VALUES (1, 'Duplicate','Tenant','269-999-9999','duplicate@email.com','2000-01-01');

#Foreign Key Test
#This should fail because tenant_id 999 does not exist in Tenant
#2
INSERT INTO Lease
VALUES (999,999,1,'2025-12-31',1000.00,1200.00);

#One-Attribute Check Test
#This should fail because payment amount must be greater than 0.
#3
INSERT INTO Payment
VALUES (1,99,'2025-04-01',-100.00,'Cash');

#Two-Attribute, One-Row Check Test
#This should fail because end_date is earlier than start_date
#4
INSERT INTO Lease
VALUES (998,1,1,'2025-12-31','2025-01-01',1000.00,1200.00);




