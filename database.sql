-- ==========================================
-- BLOOD DONATION PORTAL - COMPLETE DATABASE
-- ==========================================

CREATE DATABASE IF NOT EXISTS blood_portal;
USE blood_portal;

-- ==========================================
-- DONORS TABLE
-- ==========================================
CREATE TABLE IF NOT EXISTS donors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    age INT NOT NULL,
    blood_group VARCHAR(5) NOT NULL,
    role ENUM('Student','Staff') NOT NULL DEFAULT 'Student',
    department VARCHAR(100) DEFAULT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- EMERGENCY REQUESTS TABLE (UPDATED)
-- ==========================================
CREATE TABLE IF NOT EXISTS requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    contact VARCHAR(50) NOT NULL,
    blood_group VARCHAR(5) NOT NULL,
    hospital_name VARCHAR(150) NOT NULL,     -- NEW FIELD
    message TEXT,
    status ENUM('Active','Closed') DEFAULT 'Active',  -- NEW
    expires_at DATETIME DEFAULT NULL,        -- NEW
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- BLOOD CAMPS TABLE (UPDATED)
-- ==========================================
CREATE TABLE IF NOT EXISTS camps (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    location VARCHAR(200) NOT NULL,
    event_date DATE NOT NULL,
    details TEXT,
    image VARCHAR(255) DEFAULT NULL,         -- NEW (camp image upload)
    approved TINYINT(1) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- CAMP REGISTRATION TABLE (UPDATED)
-- ==========================================
CREATE TABLE IF NOT EXISTS camp_signups (
    id INT AUTO_INCREMENT PRIMARY KEY,
    camp_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20) NOT NULL,
    upload_image VARCHAR(255) DEFAULT NULL,   -- NEW (student upload proof)
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (camp_id) REFERENCES camps(id) ON DELETE CASCADE
);

-- ==========================================
-- FEEDBACK / CONTACT TABLE (NEW)
-- ==========================================
CREATE TABLE IF NOT EXISTS feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- ADMINS TABLE (IMPROVED)
-- ==========================================
CREATE TABLE IF NOT EXISTS admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- DEFAULT ADMIN ACCOUNT
-- username: admin
-- password: admin123
-- (Use password_hash() in production)
-- ==========================================
INSERT INTO admins (username, password)
VALUES ('admin', MD5('admin123'))
ON DUPLICATE KEY UPDATE username=username;