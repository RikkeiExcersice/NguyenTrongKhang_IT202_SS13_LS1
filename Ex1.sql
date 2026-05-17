DROP TRIGGER IF EXISTS PreventPastAppointments;
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không thể đặt lịch khám vào thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;
UPDATE Appointments
SET appointment_date = '2024-01-01 08:00:00'
WHERE appointment_id = 104;

UPDATE Appointments
SET appointment_date = '2026-12-20 14:00:00'
WHERE appointment_id = 104;