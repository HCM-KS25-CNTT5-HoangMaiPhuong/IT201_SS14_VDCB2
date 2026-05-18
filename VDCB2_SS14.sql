DROP PROCEDURE TransferBed;
DELIMITER //
CREATE PROCEDURE TransferBed(IN p_patient_id INT, IN p_new_bed_id INT)
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
		ROLLBACK;
  END ;

  START TRANSACTION;

  UPDATE Beds SET patient_id = NULL WHERE patient_id = p_patient_id;

	UPDATE Beds 
	SET 
			patient_id = p_patient_id
	WHERE
			bed_id = p_new_bed_id;
  COMMIT;
END //

/* [Vận dụng cơ bản 2] Quản lý chuyển giường bệnh nhân

Phần A

- Phân tích: Việc bệnh nhân lơ lửng không có giường bệnh như trên đang vi phạm tính chất **_Atomicity_** trong nguyên tắc **_ACID_**
  - Hoặc là tất cả hoàn thành hoặc là tất cả không hoàn thành