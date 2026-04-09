create database real_estate;
use real_estate;

CREATE TABLE Owners (
    owner_id INT PRIMARY KEY AUTO_INCREMENT,
    owner_name VARCHAR(200),
    phone VARCHAR(50),
    email VARCHAR(150)
);


CREATE TABLE Properties (
    property_id INT PRIMARY KEY AUTO_INCREMENT,
    owner_id INT,
    property_name VARCHAR(200),
    property_type VARCHAR(50),   
    address VARCHAR(255),
    city VARCHAR(100),

    FOREIGN KEY (owner_id) REFERENCES Owners(owner_id)
);

CREATE TABLE Tenants (
    tenant_id INT PRIMARY KEY AUTO_INCREMENT,
    tenant_name VARCHAR(200),
    phone VARCHAR(50),
    email VARCHAR(150)
);

CREATE TABLE Leases (
    lease_id INT PRIMARY KEY AUTO_INCREMENT,
    property_id INT,
    tenant_id INT,
    lease_start DATE,
    lease_end DATE,
    monthly_rent DECIMAL(10,2),

    FOREIGN KEY (property_id) REFERENCES Properties(property_id),
    FOREIGN KEY (tenant_id) REFERENCES Tenants(tenant_id)
);

CREATE TABLE RentPayments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    lease_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),

    FOREIGN KEY (lease_id) REFERENCES Leases(lease_id)
);

CREATE TABLE Maintenance (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    property_id INT,
    request_date DATE,
    description VARCHAR(255),
    status VARCHAR(50),        
    cost DECIMAL(10,2),

    FOREIGN KEY (property_id) REFERENCES Properties(property_id)
);

INSERT INTO Owners (owner_name, phone, email) VALUES
('Raj Sharma', '9876543210', 'raj@mail.com'),
('Anjali Gupta', '9822113344', 'anjali@mail.com'),
('Rohan Mehta', '9988776655', 'rohan@mail.com'),
('Priya Singh', '9123456780', 'priya@mail.com'),
('Karan Patel', '9988112233', 'karan@mail.com'),
('Sana Khan', '9898989898', 'sana@mail.com'),
('Vivek Das', '9090909090', 'vivek@mail.com'),
('Manish Jain', '9776655443', 'manish@mail.com'),
('Nidhi Joshi', '9665544332', 'nidhi@mail.com'),
('Akash Verma', '9554433221', 'akash@mail.com');

INSERT INTO Properties (owner_id, property_name, property_type, address, city) VALUES
(1, 'Green Apartments', 'Apartment', 'MG Road', 'Mumbai'),
(2, 'Sunshine Homes', 'House', 'Link Road', 'Mumbai'),
(3, 'Blue Towers', 'Apartment', 'Park Street', 'Delhi'),
(4, 'Pearl Residency', 'Apartment', 'Station Road', 'Pune'),
(5, 'Elite Plaza', 'Commercial', 'Main Market', 'Ahmedabad'),
(6, 'Ocean View', 'Apartment', 'Beach Road', 'Goa'),
(7, 'Silver Heights', 'Apartment', 'Hill Road', 'Shimla'),
(8, 'Royal Enclave', 'House', 'Fort Street', 'Chennai'),
(9, 'Emerald Square', 'Apartment', 'Green Road', 'Bangalore'),
(10,'Diamond Arcade', 'Commercial', 'IT Park', 'Hyderabad');

INSERT INTO Tenants (tenant_name, phone, email) VALUES
('Suresh Kumar', '9998887776', 'suresh@mail.com'),
('Meera N', '9955443322', 'meera@mail.com'),
('Arjun Rao', '9877676767', 'arjun@mail.com'),
('Fatima Sheikh', '9099223322', 'fatima@mail.com'),
('Ravi Sharma', '9876543211', 'ravi@mail.com'),
('Divya Shah', '9000001122', 'divya@mail.com'),
('Vikas Yadav', '9800112244', 'vikas@mail.com'),
('Neha Kapoor', '9700334455', 'neha@mail.com'),
('Amit Chawla', '9600221133', 'amit@mail.com'),
('Pooja Mishra', '9500112233', 'pooja@mail.com');

INSERT INTO Leases (property_id, tenant_id, lease_start, lease_end, monthly_rent) VALUES
(1, 1, '2024-01-01', '2024-12-31', 20000),
(2, 2, '2024-02-01', '2024-11-30', 18000),
(3, 3, '2024-03-01', '2024-12-31', 25000),
(4, 4, '2024-01-15', '2024-10-15', 15000),
(5, 5, '2024-04-01', '2024-12-31', 50000),
(6, 6, '2024-05-01', '2024-12-31', 22000),
(7, 7, '2024-01-10', '2024-12-31', 17000),
(8, 8, '2024-02-20', '2024-12-20', 24000),
(9, 9, '2024-03-05', '2024-12-05', 30000),
(10,10,'2024-04-10', '2024-12-31', 45000);

INSERT INTO RentPayments (lease_id, payment_date, amount) VALUES
(1, '2024-01-05', 20000),
(1, '2024-02-05', 20000),
(2, '2024-02-10', 18000),
(3, '2024-03-10', 25000),
(4, '2024-01-20', 15000),
(5, '2024-04-05', 50000),
(6, '2024-05-10', 22000),
(7, '2024-01-15', 17000),
(8, '2024-02-25', 24000),
(9, '2024-03-10', 30000);

INSERT INTO Maintenance (property_id, request_date, description, status, cost) VALUES
(1, '2024-02-10', 'Water leakage', 'Closed', 1500),
(2, '2024-03-01', 'Power issue', 'Open', 800),
(3, '2024-01-20', 'AC repair', 'Closed', 2000),
(4, '2024-02-15', 'Painting work', 'Open', 5000),
(5, '2024-04-10', 'Lift maintenance', 'Closed', 12000),
(6, '2024-03-25', 'Plumbing issue', 'Closed', 700),
(7, '2024-01-18', 'Window repair', 'Open', 500),
(8, '2024-02-12', 'Electrical wiring', 'Closed', 3500),
(9, '2024-03-20', 'Garden cleaning', 'Closed', 900),
(10,'2024-04-05', 'Gate repair', 'Open', 1400);


-----------------------------KPIS-------------------------------------------;
1)total properties;

SELECT COUNT(*) AS Total_Properties
FROM Properties;

2)total tenants;

SELECT COUNT(*) AS Total_Tenants
FROM Tenants;

3)Total Rent Collected;

SELECT SUM(amount) AS Total_Rent_Collected
FROM RentPayments;

4)Open Maintenance Requests;

SELECT COUNT(*) AS Open_Requests
FROM Maintenance
WHERE status = 'Open';


5)PROPERTIES with maintenance issues;

SELECT p.property_name,
       COUNT(m.request_id) AS Issues
FROM Properties p
LEFT JOIN Maintenance m
    ON p.property_id = m.property_id
GROUP BY p.property_name;


6)Tenant Count Per Property;

SELECT 
    p.property_name,
    COUNT(l.tenant_id) AS Active_Tenants
FROM Properties p
LEFT JOIN Leases l ON p.property_id = l.property_id
GROUP BY p.property_name;


7)Upcoming Lease Expiries (Next 30 Days);

SELECT 
    lease_id,
    tenant_id,
    property_id,
    lease_end
FROM Leases
WHERE lease_end BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);





