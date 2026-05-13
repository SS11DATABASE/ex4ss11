DELIMITER //
CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(20),
    OUT p_total_debt DECIMAL(15,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_debt DECIMAL(15,2);
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_message = 'Lỗi: Không được bỏ trống cả ID và Phone';
    
    ELSE
        IF p_patient_id IS NOT NULL THEN
            SELECT total_debt INTO v_debt
            FROM Patients
            WHERE patient_id = p_patient_id;
        END IF;
        IF v_debt IS NULL AND p_phone IS NOT NULL THEN
            SELECT total_debt INTO v_debt
            FROM Patients
            WHERE phone = p_phone;
        END IF;
        IF v_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SET p_total_debt = v_debt;
            SET p_message = 'Đã tra cứu thành công';
        END IF;
    END IF;
END //

DELIMITER ;

CALL GetPatientDebt(101, NULL, @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;

CALL GetPatientDebt(NULL, '0909123456', @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;

CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;

CALL GetPatientDebt(9999, '0000000000', @debt, @msg);
SELECT @debt AS TongNo, @msg AS ThongBao;
