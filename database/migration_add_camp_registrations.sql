-- Migration: Add camp_registrations table and max_slots to camps
-- Run this SQL script to add the camp registration functionality

USE raktsetu;

-- Add max_slots column to camps table (check if column exists first)
SET @dbname = DATABASE();
SET @tablename = 'camps';
SET @columnname = 'max_slots';
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (TABLE_SCHEMA = @dbname)
      AND (TABLE_NAME = @tablename)
      AND (COLUMN_NAME = @columnname)
  ) > 0,
  'SELECT 1',
  CONCAT('ALTER TABLE ', @tablename, ' ADD COLUMN ', @columnname, ' INT DEFAULT 50')
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- Create camp_registrations table if it doesn't exist
CREATE TABLE IF NOT EXISTS camp_registrations (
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
