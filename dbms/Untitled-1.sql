CREATE DATABASE Student ;
USE Student ;
CREATE TABLE sarmi(
    Student_Id INT PRIMARY KEY,
     Name VARCHAR(50) NOT NULL,
     Email VARCHAR(50) UNIQUE,
     Age INT CHECK (Age>=20));
INSERT INTO sarmi(Student_Id,Name,Email,Age) 
VALUES (101,'sarmila','sarmila@gmail.com',20),(102,'shivesh','shivesh@gmail.com',29),
(103,'ragavi','ragavi@gmail.com',21),(104,'pavi','pavi@gmail.com',25);
SELECT * FROM sarmi;
UPDATE sarmi SET Age=22 WHERE Student_Id = 101;
SELECT * FROM sarmi;
DELETE FROM sarmi WHERE Student_Id = 102;
SELECT * FROM sarmi;
INSERT INTO sarmi(Student_Id,Name,Email,Age) 
VALUES (101,'sarmila','sarmila@gmail.com',20);
INSERT INTO sarmi(Student_Id,Name,Email,Age) 
VALUES (105,Null,'example@gmail.com',20);
INSERT INTO sarmi(Student_Id,Name,Email,Age) 
VALUES (106,'thangam','ragavi@gmail.com',25);
INSERT INTO sarmi(Student_Id,Name,Email,Age) 
VALUES (107,'kamakshi','kamakshi@gmail.com',18);