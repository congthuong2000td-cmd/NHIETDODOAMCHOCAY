CREATE DATABASE IF NOT EXISTS doancoso1;
USE doancoso1;

CREATE TABLE IF NOT EXISTS sensordata (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sensor VARCHAR(50),
    location VARCHAR(100),
    value1 FLOAT,
    value2 FLOAT,
    value3 FLOAT,
    reading_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS relay_control (
    id INT AUTO_INCREMENT PRIMARY KEY,
    state1 VARCHAR(10) DEFAULT 'off',
    mode1 VARCHAR(10) DEFAULT 'manual',
    state2 VARCHAR(10) DEFAULT 'off',
    mode2 VARCHAR(10) DEFAULT 'manual'
);

-- Initialize relay_control row for id = 1
INSERT IGNORE INTO relay_control (id, state1, mode1, state2, mode2) 
VALUES (1, 'off', 'manual', 'off', 'manual');

-- Insert sample data for the interface to display smoothly
INSERT INTO sensordata (sensor, location, value1, value2, value3) VALUES 
('Sensor 1', 'Garden', 26.5, 65.0, 80.0),
('Sensor 1', 'Garden', 27.2, 63.5, 75.0),
('Sensor 1', 'Garden', 28.0, 60.0, 70.0),
('Sensor 1', 'Garden', 27.8, 61.2, 72.0),
('Sensor 1', 'Garden', 28.5, 59.5, 68.0),
('Sensor 1', 'Garden', 29.1, 58.0, 65.0),
('Sensor 1', 'Garden', 29.8, 55.5, 63.0),
('Sensor 1', 'Garden', 30.5, 53.0, 60.0),
('Sensor 1', 'Garden', 31.0, 50.0, 55.0),
('Sensor 1', 'Garden', 30.2, 52.5, 58.0),
('Sensor 1', 'Garden', 29.5, 54.0, 62.0),
('Sensor 1', 'Garden', 28.8, 56.5, 65.0),
('Sensor 1', 'Garden', 28.2, 58.0, 68.0),
('Sensor 1', 'Garden', 27.5, 61.0, 72.0),
('Sensor 1', 'Garden', 26.8, 64.5, 76.0),
('Sensor 1', 'Garden', 26.2, 67.0, 79.0),
('Sensor 1', 'Garden', 25.5, 70.0, 83.0),
('Sensor 1', 'Garden', 25.0, 73.5, 87.0),
('Sensor 1', 'Garden', 25.8, 70.0, 84.0),
('Sensor 1', 'Garden', 26.4, 68.0, 81.0);

DROP TABLE IF EXISTS users;
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert dummy user (admin@gmail.com / password)
INSERT IGNORE INTO users (name, email, password) VALUES 
('Admin', 'admin@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');
