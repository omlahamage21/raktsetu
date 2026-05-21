-- Simple Migration: Add camp_registrations table
-- Run this if the above migration doesn't work

USE raktsetu;

-- Add max_slots column (run this even if column exists - it will fail gracefully)
ALTER TABLE camps ADD COLUMN max_slots INT DEFAULT 50;

-- Create camp_registrations table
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

