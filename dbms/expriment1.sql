
CREATE DATABASE smart_city_db;

USE smart_city_db;

CREATE TABLE Traffic (
    traffic_id INT PRIMARY KEY,
    junction_name VARCHAR(50) NOT NULL,
    signal_status VARCHAR(20) NOT NULL,
    vehicle_count INT CHECK (vehicle_count >= 0),
    area VARCHAR(50) NOT NULL
);

INSERT INTO Traffic VALUES
(1, 'Gandhipuram', 'Red', 45, 'Coimbatore');

INSERT INTO Traffic VALUES
(2, 'RS Puram', 'Green', 30, 'Coimbatore');

INSERT INTO Traffic VALUES
(3, 'Peelamedu', 'Yellow', 25, 'Coimbatore');

SELECT * FROM Traffic;

UPDATE Traffic
SET vehicle_count = 50
WHERE traffic_id = 2;

SELECT * FROM Traffic;

DELETE FROM Traffic
WHERE traffic_id = 3;

SELECT * FROM Traffic;
```