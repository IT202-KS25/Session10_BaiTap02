CREATE DATABASE Hospital_DB;
USE Hospital_DB;

CREATE TABLE Patients (
  Patient_ID  INT PRIMARY KEY AUTO_INCREMENT,
  Full_Name   VARCHAR(100),
  Phone       VARCHAR(15),
  Age         INT,
  Address     VARCHAR(200)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 500000 DO
    INSERT INTO Patients (Full_Name, Phone, Age, Address)
    VALUES (
      CONCAT('Patient ', i),
      CONCAT('090', i),
      FLOOR(RAND() * 100),
      'Ho Chi Minh City'
    );
    SET i = i + 1;
  END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '09012345';
EXPLAIN SELECT * FROM Patients WHERE Phone = '09012345';

CREATE INDEX idx_phone ON Patients (Phone);
EXPLAIN SELECT * FROM Patients WHERE Phone = '09012345';
SELECT * FROM Patients WHERE Phone = '09012345';
