USE RikkeiClinicDB;
-- BƯỚC 1:
-- Tạo Stored Procedure để xử lý tính tiền bệnh nhân

-- BƯỚC 2:
-- Nhận dữ liệu đầu vào gồm:
-- + Loại bệnh nhân (BHYT / VIP / THUONG)
-- + Tổng chi phí khám chữa bệnh
-- Đồng thời khai báo tham số OUT để trả kết quả tính toán và thông báo

-- BƯỚC 3:
-- Kiểm tra dữ liệu:
-- + Nếu tổng chi phí < 0
--   => không cho phép tính toán
--   => trả về số tiền = 0
--   => trả về thông báo lỗi
--
-- + Nếu dữ liệu hợp lệ:
--   => BHYT: bệnh nhân chỉ thanh toán 20%
--   => VIP: giảm 10% tổng chi phí
--   => THUONG: thanh toán toàn bộ

-- BƯỚC 4:
-- Trả kết quả cuối cùng ra ngoài bằng tham số OUT
-- Bao gồm:
-- + Số tiền cần thanh toán
-- + Thông báo xử lý thành công hoặc lỗi


DELIMITER $$

CREATE PROCEDURE calculate_patient_payment(
    IN p_patient_type VARCHAR(20),
    IN p_total_cost DECIMAL(18,2),
    OUT p_final_amount DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    -- Kiểm tra chi phí âm
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'LỖI : CHI PHÍ PHẢI LỚN HƠN 0';
    ELSE
        -- Bệnh nhân BHYT
        IF p_patient_type = 'BHYT' THEN
            SET p_final_amount = p_total_cost * 0.2;
        -- Bệnh nhân VIP
        ELSEIF p_patient_type = 'VIP' THEN
            SET p_final_amount = p_total_cost * 0.9;
        -- Bệnh nhân thường
        ELSE
            SET p_final_amount = p_total_cost;
        END IF;
        SET p_message = 'ĐÃ TÍNH TOÁN XONG';
    END IF;
END $$

DELIMITER ;

CALL calculate_patient_payment(
    'BHYT',
    1000000,
    @final_amount,
    @message
);

SELECT @final_amount, @message;

CALL calculate_patient_payment(
    'VIP',
    1000000,
    @final_amount,
    @message
);

SELECT @final_amount, @message;

CALL calculate_patient_payment(
    'THUONG',
    1000000,
    @final_amount,
    @message
);

SELECT @final_amount, @message;

CALL calculate_patient_payment(
    'VIP',
    -500000,
    @final_amount,
    @message
);

SELECT @final_amount, @message;