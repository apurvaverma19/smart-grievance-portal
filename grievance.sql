-- Digital Grievance Portal - database (MySQL / MariaDB, works with XAMPP)
-- Import this file in phpMyAdmin. It creates the database, 6 tables and sample data.
-- Demo passwords: students = 1234, all admin/office logins = admin123 (stored hashed).

CREATE DATABASE IF NOT EXISTS grievance_portal;
USE grievance_portal;

DROP TABLE IF EXISTS feedback;
DROP TABLE IF EXISTS history;
DROP TABLE IF EXISTS replies;
DROP TABLE IF EXISTS complaints;
DROP TABLE IF EXISTS flow_levels;
DROP TABLE IF EXISTS users;

-- 1. users: students and admin/office logins
CREATE TABLE users (
  user_id     INT AUTO_INCREMENT PRIMARY KEY,
  username    VARCHAR(50)  NOT NULL UNIQUE,
  password    VARCHAR(255) NOT NULL,
  role        ENUM('student','admin') NOT NULL,
  name        VARCHAR(100) NOT NULL,
  email       VARCHAR(100),
  roll_no     VARCHAR(30),
  dob         DATE,
  office_name VARCHAR(60)          -- only for admin logins, e.g. 'Hostel Warden'
);

-- 2. flow_levels: the campus ladder (who handles each type at each level)
-- High priority complaints skip the middle levels (first and last office only) in the PHP code.
CREATE TABLE flow_levels (
  flow_id     INT AUTO_INCREMENT PRIMARY KEY,
  type        VARCHAR(40) NOT NULL,
  level_no    INT NOT NULL,
  office_name VARCHAR(60) NOT NULL,
  UNIQUE (type, level_no)
);

-- 3. complaints
CREATE TABLE complaints (
  complaint_id     INT AUTO_INCREMENT PRIMARY KEY,   -- shown to users as CMP-0001
  user_id          INT NOT NULL,
  type             VARCHAR(40) NOT NULL,
  description      TEXT NOT NULL,
  priority         ENUM('low','medium','high') NOT NULL DEFAULT 'medium',
  status           ENUM('pending','progress','resolved') NOT NULL DEFAULT 'pending',
  is_anonymous     TINYINT(1) NOT NULL DEFAULT 0,
  attachment       VARCHAR(255) NULL,
  current_level    INT NOT NULL DEFAULT 0,
  level_changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  parents_informed TINYINT(1) NOT NULL DEFAULT 0,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 4. replies from offices to the student
CREATE TABLE replies (
  reply_id     INT AUTO_INCREMENT PRIMARY KEY,
  complaint_id INT NOT NULL,
  office_name  VARCHAR(60) NOT NULL,
  reply_text   TEXT NOT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id)
);

-- 5. history: log of what happened to each complaint
CREATE TABLE history (
  history_id   INT AUTO_INCREMENT PRIMARY KEY,
  complaint_id INT NOT NULL,
  action_text  VARCHAR(255) NOT NULL,
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id)
);

-- 6. feedback: one rating per resolved complaint
CREATE TABLE feedback (
  feedback_id  INT AUTO_INCREMENT PRIMARY KEY,
  complaint_id INT NOT NULL UNIQUE,
  rating       TINYINT NOT NULL,
  comment      VARCHAR(255),
  FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id)
);

-- ---------- Sample data ----------
INSERT INTO users (username, password, role, name, email, roll_no, dob, office_name) VALUES
  ('rahul', '$2y$10$XzlgAWghtFWP7Tq8/NCu0uziKJ8quI.BR2PVmoZlsHNJEJBr5AZam', 'student', 'Rahul Verma', 'rahul@campus.edu', 'BCA/40001/24', '2003-05-14', NULL),
  ('priya', '$2y$10$XzlgAWghtFWP7Tq8/NCu0uziKJ8quI.BR2PVmoZlsHNJEJBr5AZam', 'student', 'Priya Nair',  'priya@campus.edu', 'BCA/40002/24', '2003-08-21', NULL),
  ('amit',  '$2y$10$XzlgAWghtFWP7Tq8/NCu0uziKJ8quI.BR2PVmoZlsHNJEJBr5AZam', 'student', 'Amit Singh',  'amit@campus.edu',  'BCA/40003/24', '2003-02-09', NULL),
  ('admin', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Registrar Office', NULL, NULL, NULL, 'Registrar Office'),
  ('advisor', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Faculty Advisor', NULL, NULL, NULL, 'Faculty Advisor'),
  ('hod', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Department Head', NULL, NULL, NULL, 'Department Head'),
  ('coordinator', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Coordinator', NULL, NULL, NULL, 'Coordinator'),
  ('director', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Director', NULL, NULL, NULL, 'Director'),
  ('warden', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Hostel Warden', NULL, NULL, NULL, 'Hostel Warden'),
  ('mess', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Mess Committee', NULL, NULL, NULL, 'Mess Committee'),
  ('library', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Librarian', NULL, NULL, NULL, 'Librarian'),
  ('transport', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Transport In-charge', NULL, NULL, NULL, 'Transport In-charge'),
  ('accounts', '$2y$10$alE.RMKpaBIuIoqwV83fQ.r2Q2KJWD0A6d8iNqhELMqpjI3kf6wn2', 'admin', 'Accounts Office', NULL, NULL, NULL, 'Accounts Office');

INSERT INTO flow_levels (type, level_no, office_name) VALUES
  ('Academic', 0, 'Faculty Advisor'),
  ('Academic', 1, 'Department Head'),
  ('Academic', 2, 'Coordinator'),
  ('Academic', 3, 'Director'),
  ('Hostel', 0, 'Hostel Warden'),
  ('Hostel', 1, 'Coordinator'),
  ('Hostel', 2, 'Director'),
  ('Mess', 0, 'Mess Committee'),
  ('Mess', 1, 'Coordinator'),
  ('Mess', 2, 'Director'),
  ('Library', 0, 'Librarian'),
  ('Library', 1, 'Coordinator'),
  ('Library', 2, 'Director'),
  ('Transport / Bus', 0, 'Transport In-charge'),
  ('Transport / Bus', 1, 'Coordinator'),
  ('Transport / Bus', 2, 'Director'),
  ('Fees & Accounts', 0, 'Accounts Office'),
  ('Fees & Accounts', 1, 'Coordinator'),
  ('Fees & Accounts', 2, 'Director'),
  ('Safety & Security', 0, 'Faculty Advisor'),
  ('Safety & Security', 1, 'Director'),
  ('Other', 0, 'Faculty Advisor'),
  ('Other', 1, 'Department Head'),
  ('Other', 2, 'Coordinator'),
  ('Other', 3, 'Director');

INSERT INTO complaints (user_id, type, description, priority, status, is_anonymous, current_level, level_changed_at, created_at) VALUES
  (1, 'Academic', 'Marks for internal assessment 2 not yet uploaded on the portal.', 'medium', 'resolved', 0, 0, NOW() - INTERVAL 6 DAY, NOW() - INTERVAL 6 DAY),
  (1, 'Hostel', 'Water leakage near room 214 washroom, has been ongoing for three days.', 'medium', 'progress', 0, 1, NOW() - INTERVAL 2 DAY, NOW() - INTERVAL 5 DAY),
  (2, 'Safety & Security', 'Main gate lights are off after 9 pm, the road feels unsafe.', 'high', 'progress', 1, 0, NOW() - INTERVAL 2 DAY, NOW() - INTERVAL 2 DAY);

INSERT INTO replies (complaint_id, office_name, reply_text, created_at) VALUES
  (1, 'Faculty Advisor', 'Marks have been uploaded. Please check the portal.', NOW() - INTERVAL 5 DAY),
  (2, 'Hostel Warden', 'Plumber has been informed and will visit tomorrow.', NOW() - INTERVAL 4 DAY);

INSERT INTO history (complaint_id, action_text, created_at) VALUES
  (1, 'Complaint filed', NOW() - INTERVAL 6 DAY),
  (2, 'Complaint filed', NOW() - INTERVAL 5 DAY),
  (2, 'Auto-escalated to Coordinator (not resolved in 3 days)', NOW() - INTERVAL 2 DAY),
  (3, 'Complaint filed', NOW() - INTERVAL 2 DAY);

INSERT INTO feedback (complaint_id, rating, comment) VALUES (1, 4, 'Quick action, thanks.');
