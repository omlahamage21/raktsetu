-- RaktSetu Blood Bank Management System Database Schema
-- Reset database
DROP DATABASE IF EXISTS raktsetu;
CREATE DATABASE raktsetu;
USE raktsetu;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS donor_otps;
DROP TABLE IF EXISTS patient_otps;
DROP TABLE IF EXISTS hospital_requests;
DROP TABLE IF EXISTS hospitals;
DROP TABLE IF EXISTS donation_history;
DROP TABLE IF EXISTS admin_otps;
DROP TABLE IF EXISTS requests;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS donors;
DROP TABLE IF EXISTS admins;
DROP TABLE IF EXISTS camp_registrations;
DROP TABLE IF EXISTS stock;
DROP TABLE IF EXISTS camps;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE admins (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    last_login_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE donors (
    donor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') NOT NULL,
    contact VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    address TEXT,
    city VARCHAR(80),
    state VARCHAR(80),
    last_donation_date DATE,
    password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    address TEXT,
    city VARCHAR(80),
    state VARCHAR(80),
    last_login_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE hospitals (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    city VARCHAR(80),
    state VARCHAR(80),
    address VARCHAR(255),
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') NOT NULL,
    quantity INT NOT NULL,
    hospital_name VARCHAR(200) NOT NULL,
    urgency ENUM('Low', 'Medium', 'High', 'Emergency') DEFAULT 'Medium',
    status ENUM('Pending', 'Approved', 'Rejected', 'Completed') DEFAULT 'Pending',
    reason TEXT,
    request_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE
);

CREATE TABLE hospital_requests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    hospital_id INT NOT NULL,
    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') NOT NULL,
    units INT NOT NULL,
    status ENUM('Pending', 'Approved', 'Rejected', 'Fulfilled') DEFAULT 'Pending',
    needed_by DATE NULL,
    notes TEXT,
    admin_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    decision_at DATETIME NULL,
    FOREIGN KEY (hospital_id) REFERENCES hospitals(id) ON DELETE CASCADE
);

CREATE TABLE donation_history (
    donation_id INT PRIMARY KEY AUTO_INCREMENT,
    donor_id INT NOT NULL,
    donation_date DATE NOT NULL,
    location VARCHAR(200),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donor_id) REFERENCES donors(donor_id) ON DELETE CASCADE
);

CREATE TABLE admin_otps (
    otp_id INT PRIMARY KEY AUTO_INCREMENT,
    admin_id INT NOT NULL,
    otp_hash VARCHAR(255) NOT NULL,
    expires_at DATETIME NOT NULL,
    used BOOLEAN DEFAULT FALSE,
    used_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES admins(admin_id) ON DELETE CASCADE
);

CREATE TABLE donor_otps (
    otp_id INT PRIMARY KEY AUTO_INCREMENT,
    donor_id INT NOT NULL,
    otp_hash VARCHAR(255) NOT NULL,
    expires_at DATETIME NOT NULL,
    used BOOLEAN DEFAULT FALSE,
    used_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (donor_id) REFERENCES donors(donor_id) ON DELETE CASCADE
);

CREATE TABLE patient_otps (
    otp_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    otp_hash VARCHAR(255) NOT NULL,
    expires_at DATETIME NOT NULL,
    used BOOLEAN DEFAULT FALSE,
    used_at DATETIME NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE
);

CREATE TABLE stock (
    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') PRIMARY KEY,
    units_available INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE camps (
    id INT PRIMARY KEY AUTO_INCREMENT,
    camp_name VARCHAR(200) NOT NULL,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    location VARCHAR(200) NOT NULL,
    organizer VARCHAR(150) NOT NULL,
    description TEXT,
    max_slots INT DEFAULT 50,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE camp_registrations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    camp_id INT NOT NULL,
    donor_id INT NOT NULL,
    slot_time TIME NOT NULL,
    status ENUM('Registered', 'Confirmed', 'Cancelled', 'Completed') DEFAULT 'Registered',
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (camp_id) REFERENCES camps(id) ON DELETE CASCADE,
    FOREIGN KEY (donor_id) REFERENCES donors(donor_id) ON DELETE CASCADE,
    UNIQUE KEY unique_donor_camp (camp_id, donor_id)
);

CREATE TABLE notifications (
    id INT PRIMARY KEY AUTO_INCREMENT,
    recipient_type ENUM('patient', 'hospital', 'admin', 'donor') NOT NULL,
    recipient_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    message TEXT NOT NULL,
    metadata JSON NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO admins (username, email, password) VALUES 
('admin', 'admin@raktsetu.in', '$2a$12$bvsiWNEvBdPHSd9MxwHAA.UPiNtTvLQIUx6fDhALxNe8CmfRJJnkW');

INSERT INTO stock (blood_group, units_available) VALUES 
('A+', 50),
('A-', 30),
('B+', 45),
('B-', 25),
('AB+', 20),
('AB-', 15),
('O+', 60),
('O-', 35);

INSERT INTO donors (name, age, gender, blood_group, contact, email, address, city, state, password, last_donation_date) VALUES 
('Rahul Kumar', 28, 'Male', 'O+', '9876543210', 'rahul@example.com', '123 Main Street', 'Mumbai', 'Maharashtra', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.s5uK.G', DATE_SUB(CURDATE(), INTERVAL 20 DAY)),
('Priya Sharma', 32, 'Female', 'A+', '9876543211', 'priya@example.com', '456 Park Avenue', 'Delhi', 'Delhi', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.s5uK.G', DATE_SUB(CURDATE(), INTERVAL 95 DAY)),
('Amit Patel', 25, 'Male', 'B+', '9876543212', 'amit@example.com', '789 Lake Road', 'Bangalore', 'Karnataka', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.s5uK.G', NULL);

INSERT INTO patients (name, contact, email, address, city, state, password) VALUES 
('Suresh Verma', '9876543213', 'suresh@example.com', '321 Oak Street', 'Chennai', 'Tamil Nadu', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.s5uK.G'),
('Meera Singh', '9876543214', 'meera@example.com', '654 Pine Road', 'Kolkata', 'West Bengal', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj/RK.s5uK.G');

INSERT INTO hospitals (name, city, state, address, email, phone) VALUES
('City Care Hospital', 'Pune', 'Maharashtra', '22 MG Road', 'contact@citycare.in', '+911234567890'),
('Metro Heart Center', 'Delhi', 'Delhi', '89 Connaught Place', 'metro@care.in', '+911112223334');

INSERT INTO hospital_requests (hospital_id, blood_group, units, status, needed_by, notes, admin_notes) VALUES
(1, 'O+', 4, 'Pending', DATE_ADD(CURDATE(), INTERVAL 3 DAY), 'Cardiac surgery', NULL),
(2, 'A-', 2, 'Approved', DATE_ADD(CURDATE(), INTERVAL 1 DAY), 'Neonatal ICU requirement', 'Approved for fulfilment');

INSERT INTO donation_history (donor_id, donation_date, location, notes) VALUES
(1, DATE_SUB(CURDATE(), INTERVAL 120 DAY), 'Mumbai', 'Routine donation'),
(1, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 'Mumbai', 'Emergency drive'),
(2, DATE_SUB(CURDATE(), INTERVAL 95 DAY), 'Delhi', 'Camp donation');

INSERT INTO requests (patient_id, blood_group, quantity, hospital_name, urgency, status, reason) VALUES 
(1, 'O+', 2, 'Apollo Hospital', 'High', 'Pending', 'Emergency surgery required'),
(2, 'A+', 1, 'Fortis Hospital', 'Medium', 'Approved', 'Regular blood transfusion');

INSERT INTO camps (camp_name, date, start_time, end_time, location, organizer, description, max_slots) VALUES 
('Blood Donation Camp - Mumbai Central', DATE_ADD(CURDATE(), INTERVAL 5 DAY), '09:00:00', '17:00:00', 'Mumbai Central Station', 'Red Cross Society', 'Annual blood donation camp at Mumbai Central', 50),
('Community Blood Drive - Delhi', DATE_ADD(CURDATE(), INTERVAL 10 DAY), '10:00:00', '18:00:00', 'Connaught Place, Delhi', 'Delhi Blood Bank', 'Community blood donation drive in Delhi', 60),
('Emergency Blood Camp - Bangalore', DATE_SUB(CURDATE(), INTERVAL 7 DAY), '08:00:00', '16:00:00', 'MG Road, Bangalore', 'Bangalore Medical Trust', 'Emergency blood donation camp for critical patients', 40);

INSERT INTO notifications (recipient_type, recipient_id, title, message) VALUES
('hospital', 2, 'Hospital request update', 'Your request for A- blood has been approved.'),
('patient', 1, 'Blood request received', 'Your request is pending review.');

CREATE INDEX idx_donors_blood_group ON donors(blood_group);
CREATE INDEX idx_donors_city ON donors(city);
CREATE INDEX idx_requests_status ON requests(status);
CREATE INDEX idx_requests_blood_group ON requests(blood_group);
CREATE INDEX idx_camps_date ON camps(date);
