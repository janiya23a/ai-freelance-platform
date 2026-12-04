USE ai_freelance_db;

DROP PROCEDURE IF EXISTS sp_find_freelancers_by_skill;
DROP PROCEDURE IF EXISTS sp_revenue_report;
DROP PROCEDURE IF EXISTS sp_register_project;

DELIMITER $$

CREATE PROCEDURE sp_find_freelancers_by_skill(IN p_skill_name VARCHAR(80))
BEGIN
    SELECT f.freelancer_id, f.full_name, f.country, f.hourly_rate,
           fs.proficiency, fs.years_experience
    FROM freelancer f
    JOIN freelancer_skill fs ON fs.freelancer_id = f.freelancer_id
    JOIN ai_skill s ON s.skill_id = fs.skill_id
    WHERE s.skill_name = p_skill_name
      AND f.account_status = 'Active'
    ORDER BY fs.years_experience DESC;
END$$

CREATE PROCEDURE sp_revenue_report(IN p_start DATE, IN p_end DATE)
BEGIN
    SELECT DATE_FORMAT(payment_date, '%Y-%m') AS month,
           COUNT(*) AS payments,
           SUM(amount) AS total_paid,
           ROUND(SUM(amount) * 0.10, 2) AS platform_fee
    FROM payment
    WHERE status = 'Paid'
      AND payment_date BETWEEN p_start AND p_end
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
    ORDER BY month;
END$$

CREATE PROCEDURE sp_register_project(
    IN p_client_id INT,
    IN p_service_id INT,
    IN p_title VARCHAR(150),
    IN p_description TEXT,
    IN p_budget DECIMAL(12,2),
    IN p_deadline DATE
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM client WHERE client_id = p_client_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Client not found';
    END IF;

    INSERT INTO project (client_id, service_id, title, description, budget, deadline)
    VALUES (p_client_id, p_service_id, p_title, p_description, p_budget, p_deadline);

    SELECT LAST_INSERT_ID() AS new_project_id;
END$$

DELIMITER ;
