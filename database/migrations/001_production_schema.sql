-- RaktSetu Production Schema Improvements
-- For existing databases: run sections incrementally. New installs: use raktsetu_full.sql

-- 1. Extend notifications for donors
ALTER TABLE notifications MODIFY COLUMN recipient_type ENUM('patient', 'hospital', 'admin', 'donor') NOT NULL;

-- 2. Hospital auth columns (skip if column exists - run: DESCRIBE hospitals first)
-- ALTER TABLE hospitals ADD COLUMN password VARCHAR(255) NULL;
-- ALTER TABLE hospitals ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
-- ALTER TABLE hospitals ADD COLUMN last_login_at DATETIME NULL;

-- 3. Medical proof for patient requests
-- ALTER TABLE requests ADD COLUMN medical_proof VARCHAR(500) NULL;

-- 4. Donor/Patient OTP tables for password reset
CREATE TABLE IF NOT EXISTS donor_otps (
  otp_id INT PRIMARY KEY AUTO_INCREMENT,
  donor_id INT NOT NULL,
  otp_hash VARCHAR(255) NOT NULL,
  expires_at DATETIME NOT NULL,
  used BOOLEAN DEFAULT FALSE,
  used_at DATETIME NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (donor_id) REFERENCES donors(donor_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS patient_otps (
  otp_id INT PRIMARY KEY AUTO_INCREMENT,
  patient_id INT NOT NULL,
  otp_hash VARCHAR(255) NOT NULL,
  expires_at DATETIME NOT NULL,
  used BOOLEAN DEFAULT FALSE,
  used_at DATETIME NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE
);

-- 5. Indexes (run each; ignore errors if index exists)
-- CREATE INDEX idx_notifications_recipient ON notifications(recipient_type, recipient_id);
-- CREATE INDEX idx_notifications_read ON notifications(is_read, created_at);
-- CREATE INDEX idx_hospital_requests_status ON hospital_requests(status);
-- CREATE INDEX idx_donation_history_donor_date ON donation_history(donor_id, donation_date);
