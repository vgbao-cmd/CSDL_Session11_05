-- PHẦN A: THIẾT KẾ KIẾN TRÚC
/*
Flow xử lý (Flowchart dạng text)
[START]

Nhận p_patient_id, p_target_dept

 Check 1: Bệnh nhân có tồn tại?

 Check 2: Có đang nằm giường không?

 Check 3: Có phải đã "Completed" không? →  STOP

 Gọi Sub: FindAvailableBed(dept)

 Check 4: Có giường trống không?
        Không -> STOP (KHÔNG giải phóng giường cũ)
		Có START TRANSACTION
(1) Lock giường mới (SELECT ... FOR UPDATE)
(2) Giải phóng giường cũ
   
(3) Gán bệnh nhân vào giường mới
   
COMMIT
   
Return kết quả
   
[END]

*/

-- PHẦN B: TRIỂN KHAI CODE
-- Procedure phụ: tìm giường trống
DROP PROCEDURE IF EXISTS FindAvailableBed;
DELIMITER $$

CREATE PROCEDURE FindAvailableBed(
    IN p_dept_id INT,
    OUT p_bed_id INT
)
BEGIN
    SELECT bed_id INTO p_bed_id
    FROM Beds
    WHERE dept_id = p_dept_id
      AND patient_id IS NULL
    LIMIT 1;
END $$

DELIMITER ;