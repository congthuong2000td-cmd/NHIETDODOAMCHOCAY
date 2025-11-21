CREATE TABLE sensordata (
    id INT IDENTITY(1,1) PRIMARY KEY,
    sensor VARCHAR(50),
    location VARCHAR(100),
    value1 FLOAT,
    value2 FLOAT,
    value3 FLOAT,
    reading_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
