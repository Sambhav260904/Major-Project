-- ============================================
--  CLOUD RESOURCE MANAGEMENT SYSTEM - crms_db
-- ============================================

CREATE DATABASE IF NOT EXISTS crms_db;
USE crms_db;

-- ---- USERS TABLE ----
CREATE TABLE users (
    user_id     INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL UNIQUE,
    password    VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    full_name   VARCHAR(100),
    role        VARCHAR(20)  DEFAULT 'user',
    status      VARCHAR(20)  DEFAULT 'active',
    created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- ---- CLOUD SERVERS TABLE ----
CREATE TABLE servers (
    server_id     INT AUTO_INCREMENT PRIMARY KEY,
    server_name   VARCHAR(100) NOT NULL,
    ip_address    VARCHAR(50)  NOT NULL,
    location      VARCHAR(100),
    provider      VARCHAR(50),
    capacity      INT          NOT NULL DEFAULT 100,
    current_load  INT          DEFAULT 0,
    status        VARCHAR(20)  DEFAULT 'active',
    added_on      TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- ---- TASKS TABLE ----
CREATE TABLE tasks (
    task_id       INT AUTO_INCREMENT PRIMARY KEY,
    task_name     VARCHAR(150) NOT NULL,
    task_type     VARCHAR(50),
    priority      INT          DEFAULT 1,
    user_id       INT,
    server_id     INT,
    algorithm     VARCHAR(50),
    status        VARCHAR(30)  DEFAULT 'pending',
    submitted_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)   REFERENCES users(user_id),
    FOREIGN KEY (server_id) REFERENCES servers(server_id)
);

-- ---- DEFAULT ADMIN ----
INSERT INTO users (username, password, email, full_name, role)
VALUES ('admin', 'admin123', 'admin@crms.com', 'System Admin', 'admin');

-- ---- SAMPLE USERS ----
INSERT INTO users (username, password, email, full_name, role) VALUES
('john',  'john123',  'john@gmail.com',  'John Kumar',   'user'),
('priya', 'priya123', 'priya@gmail.com', 'Priya Sharma', 'user');

-- ---- SAMPLE CLOUD SERVERS ----
INSERT INTO servers (server_name, ip_address, location, provider, capacity) VALUES
('AWS-US-East-1',   '54.10.20.101', 'USA East',      'Amazon AWS',      100),
('Azure-Europe-1',  '40.20.30.202', 'Europe West',   'Microsoft Azure',  80),
('GCP-Asia-South',  '34.50.60.303', 'Mumbai, India', 'Google Cloud',    120),
('AWS-Mumbai-1',    '52.70.80.404', 'Mumbai, India', 'Amazon AWS',       90);
