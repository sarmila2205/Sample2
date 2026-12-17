CREATE DATABASE Smart_City_Management;
USE Smart_City_Management;
CREATE TABLE Citizen (
    Citizen_ID INT PRIMARY KEY,
    Citizen_Name VARCHAR(50) NOT NULL,
    Area VARCHAR(50),
    Phone VARCHAR(15)
);
CREATE TABLE Utility (
    Utility_ID INT PRIMARY KEY,
    Utility_Type VARCHAR(30) NOT NULL,
    Status VARCHAR(20)
);
CREATE TABLE Service_Request (
    Request_ID INT PRIMARY KEY,
    Citizen_ID INT,
    Utility_ID INT,
    Request_Date DATE,
    Description VARCHAR(100),
    FOREIGN KEY (Citizen_ID)
        REFERENCES Citizen(Citizen_ID),
    FOREIGN KEY (Utility_ID)
        REFERENCES Utility(Utility_ID)
);
INSERT INTO Citizen VALUES
(1, 'Sarmila', 'Anna Nagar', '9876543210'),
(2, 'Shiveshnitha', 'KK Nagar', '9876543211'),
(3, 'Ragavi', 'Gandhipuram', '9876543212');
INSERT INTO Utility VALUES
(101, 'Water', 'Available'),
(102, 'Electricity', 'Available'),
(103, 'Waste Management', 'Active');
INSERT INTO Service_Request VALUES
(1, 1, 101, '2026-10-17', 'Water leakage'),
(2, 2, 102, '2026-10-17', 'Power interruption'),
(3, 3, 103, '2026-10-17', 'Waste collection');
SELECT * FROM Citizen;
SELECT * FROM Utility;
SELECT * FROM Service_Request;
INSERT INTO Service_Request VALUES
(4, 999, 101, '2026-10-17', 'Water complaint');
