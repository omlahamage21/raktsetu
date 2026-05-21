-- Migration: Add blood_banks and blood_inventory tables for multi-bank support
-- Run this after 001_production_schema.sql and raktsetu.sql

USE raktsetu;

-- Blood banks table (hospitals/blood centers that store blood)
CREATE TABLE IF NOT EXISTS blood_banks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    city VARCHAR(80),
    state VARCHAR(80),
    address TEXT,
    contact VARCHAR(20),
    email VARCHAR(120),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Blood inventory per bank (blood group + units at each bank)
CREATE TABLE IF NOT EXISTS blood_inventory (
    id INT PRIMARY KEY AUTO_INCREMENT,
    blood_bank_id INT NOT NULL,
    blood_group ENUM('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-') NOT NULL,
    units_available INT DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (blood_bank_id) REFERENCES blood_banks(id) ON DELETE CASCADE,
    UNIQUE KEY unique_bank_group (blood_bank_id, blood_group)
);

CREATE INDEX idx_blood_banks_city ON blood_banks(city);
CREATE INDEX idx_blood_inventory_bank ON blood_inventory(blood_bank_id);

-- Optional: Insert default "Central" blood bank linked to existing stock
INSERT IGNORE INTO blood_banks (name, city, state, address, contact) 
VALUES ('RaktSetu Central Blood Bank', 'Mumbai', 'Maharashtra', 'Central Office', '+91 1800-123-4567');
