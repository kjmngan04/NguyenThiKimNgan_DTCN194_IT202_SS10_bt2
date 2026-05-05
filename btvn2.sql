create database bt2;
use bt2;

create table patients (
Patient_ID int auto_increment primary key,
Full_Name varchar(100),
Age int,
Room_Number int,
HIV_Status varchar(50),
Mental_Health_History varchar(255),
Phone varchar(100) unique,
Address varchar(100)
);


DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 500000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
SET i = i + 1;
END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

select * from Patients where Phone = '090450000';
explain select * from Patients where Phone = '090450000';
-- tốc độ thực thi chậm

create index idx_phone on patients(Phone);
select * from patients where Phone = '090450000';
explain select * from patients where Phone = '090450000';
-- suy ra có index tốc độ sẽ nhanh hơn
