USE ai_freelance_db;

DROP FUNCTION IF EXISTS fn_platform_fee;
DROP FUNCTION IF EXISTS fn_freelancer_rating;
DROP FUNCTION IF EXISTS fn_outstanding_amount;

DELIMITER $$

CREATE FUNCTION fn_platform_fee(p_amount DECIMAL(12,2), p_percent DECIMAL(5,2))
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN

    IF p_amount IS NULL OR p_amount < 0 OR p_percent IS NULL OR p_percent < 0 THEN
        RETURN 0.00;
    END IF;

    RETURN ROUND(p_amount * p_percent / 100, 2);
END$$

CREATE FUNCTION fn_freelancer_rating(p_freelancer_id INT)
RETURNS DECIMAL(3,2)
READS SQL DATA
BEGIN
    DECLARE v_avg DECIMAL(4,2);

    SELECT ROUND(AVG(r.rating), 2)
      INTO v_avg
      FROM review r
      JOIN assignment a ON r.assignment_id = a.assignment_id
     WHERE a.freelancer_id = p_freelancer_id
       AND r.reviewer_type = 'Client';

    RETURN IFNULL(v_avg, 0.00);
END$$

CREATE FUNCTION fn_outstanding_amount(p_assignment_id INT)
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE v_agreed DECIMAL(12,2);
    DECLARE v_paid   DECIMAL(12,2);

    SELECT agreed_amount INTO v_agreed
      FROM assignment
     WHERE assignment_id = p_assignment_id;

    IF v_agreed IS NULL THEN
        RETURN 0.00;
    END IF;

    SELECT IFNULL(SUM(amount), 0) INTO v_paid
      FROM payment
     WHERE assignment_id = p_assignment_id
       AND status = 'Paid';

    RETURN v_agreed - v_paid;
END$$

DELIMITER ;

