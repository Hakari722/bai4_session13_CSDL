CREATE DATABASE bai4_session13;
USE bai4_session13;


CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    status VARCHAR(20)
);

DELIMITER //

CREATE TRIGGER PreventDoubleBooking_Insert
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN

    IF EXISTS (
        SELECT appointment_id
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id
        AND appointment_date = NEW.appointment_date
        AND status <> 'Cancelled'
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT ='Loi: Bac si da co lich hen vao khung gio nay';
    END IF;

END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER PreventDoubleBooking_Update
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF EXISTS (
        SELECT appointment_id
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id
        AND appointment_date = NEW.appointment_date
        AND status <> 'Cancelled'
        AND appointment_id <> OLD.appointment_id
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';

    END IF;

END //

DELIMITER ;

INSERT INTO Appointments
VALUES
(1, 1, 101, '2027-01-10 08:00:00', 'Pending');

INSERT INTO Appointments
VALUES
(2, 2, 101, '2027-01-10 08:00:00', 'Pending');

INSERT INTO Appointments
VALUES
(3, 3, 101, '2027-01-10 09:00:00', 'Cancelled');

INSERT INTO Appointments
VALUES
(4, 4, 101, '2027-01-10 09:00:00', 'Pending');

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 1;