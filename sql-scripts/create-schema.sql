CREATE DATABASE IF NOT EXISTS titanic_db;
USE titanic_db;

-- Lookup table: ticket classes (import first — no foreign keys)
CREATE TABLE IF NOT EXISTS ticket_class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(20) NOT NULL
);

-- Lookup table: embarkation ports (import second — no foreign keys)
CREATE TABLE IF NOT EXISTS port (
    port_id INT PRIMARY KEY,
    port_name VARCHAR(50) NOT NULL
);

-- Main table: passengers (import last — has foreign keys)
CREATE TABLE IF NOT EXISTS passengers (
    passenger_id INT PRIMARY KEY,
    name VARCHAR(200),
    sex VARCHAR(10),
    age FLOAT,
    sib_sp INT,
    parch INT,
    ticket VARCHAR(50),
    fare FLOAT,
    cabin VARCHAR(50),
    survived TINYINT,
    class_id INT,
    port_id INT,
    FOREIGN KEY (class_id) REFERENCES ticket_class(class_id),
    FOREIGN KEY (port_id) REFERENCES port(port_id)
);
