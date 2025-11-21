CREATE TABLE relay_control (
    id INT PRIMARY KEY,
    state1 VARCHAR(10) NOT NULL DEFAULT 'off',
    state2 VARCHAR(10) NOT NULL DEFAULT 'off',
    mode1 VARCHAR(10) NOT NULL DEFAULT 'manual',
    mode2 VARCHAR(10) NOT NULL DEFAULT 'manual',
    updated_at DATETIME DEFAULT GETDATE()
);
