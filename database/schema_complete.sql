-- RaktSetu Production-Ready Schema (Migration 003)
-- Blood Donation Management System (e-RaktKosh Style)
-- Run after raktsetu.sql

USE raktsetu;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS blood_inventory;
DROP TABLE IF EXISTS activity_logs;
DROP TABLE IF EXISTS blood_banks;
SET FOREIGN_KEY_CHECKS = 1;

-- Blood Banks (with login capability)
CREATE TABLE blood_banks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    license_number VARCHAR(100),
    city VARCHAR(80) NOT NULL,
    state VARCHAR(80) NOT NULL,
    address TEXT,
    pincode VARCHAR(10),
    contact VARCHAR(20) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_at DATETIME NULL,
    latitude DECIMAL(10, 8) NULL,
    longitude DECIMAL(11, 8) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Blood Inventory (per bank, per blood group, per component)
CREATE TABLE blood_inventory (
    id INT PRIMARY KEY AUTO_INCREMENT,
    blood_bank_id INT NOT NULL,
    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') NOT NULL,
    component ENUM('Whole Blood', 'Plasma', 'Platelets', 'RBC') DEFAULT 'Whole Blood',
    units_available INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (blood_bank_id) REFERENCES blood_banks(id) ON DELETE CASCADE,
    UNIQUE KEY unique_bank_group_component (blood_bank_id, blood_group, component)
);

-- Activity logs for admin dashboard
CREATE TABLE activity_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    actor_type ENUM('admin', 'blood_bank', 'donor', 'patient', 'hospital') NOT NULL,
    actor_id INT NOT NULL,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50),
    entity_id INT,
    details JSON,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_actor (actor_type, actor_id),
    INDEX idx_created (created_at)
);

CREATE INDEX idx_blood_banks_city ON blood_banks(city);
CREATE INDEX idx_blood_banks_state ON blood_banks(state);
CREATE INDEX idx_blood_inventory_bank ON blood_inventory(blood_bank_id);
CREATE INDEX idx_blood_inventory_group ON blood_inventory(blood_group);

-- Seed: Central blood bank
INSERT INTO blood_banks (name, city, state, address, contact, email, password) VALUES 
('RaktSetu Central Blood Bank', 'Mumbai', 'Maharashtra', 'Central Office, Mumbai', '+911800123456', 'central@raktsetu.in', '$2a$12$bvsiWNEvBdPHSd9MxwHAA.UPiNtTvLQIUx6fDhALxNe8CmfRJJnkW');

-- Initialize blood_inventory from stock table
INSERT INTO blood_inventory (blood_bank_id, blood_group, component, units_available)
SELECT 1, blood_group, 'Whole Blood', units_available FROM stock;
