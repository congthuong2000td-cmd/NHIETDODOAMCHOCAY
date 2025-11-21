CREATE DATABASE doancoso1;
GO
USE doancoso1;
GO
CREATE TABLE sensordata (
    id INT IDENTITY(1,1) PRIMARY KEY,
    sensor VARCHAR(50),
    location VARCHAR(100),
    value1 FLOAT,
    value2 FLOAT,
    value3 FLOAT,
    reading_time DATETIME DEFAULT GETDATE()
);
CREATE INDEX idx_reading_time ON sensordata(reading_time);
