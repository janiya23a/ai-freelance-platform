USE ai_freelance_db;

DROP TRIGGER IF EXISTS trg_assignment_after_insert;

DELIMITER $$
CREATE TRIGGER trg_assignment_after_insert
AFTER INSERT ON assignment
FOR EACH ROW
BEGIN
    -- in progres 
    UPDATE project
    SET status = 'In Progress'
    WHERE project_id = NEW.project_id;

    -- 2. accept otheres reject
    IF NEW.proposal_id IS NOT NULL THEN
        UPDATE proposal
        SET status = 'Accepted'
        WHERE proposal_id = NEW.proposal_id;

        UPDATE proposal
        SET status = 'Rejected'
        WHERE project_id = NEW.project_id
          AND proposal_id <> NEW.proposal_id
          AND status = 'Pending';
    END IF;
END$$
DELIMITER ;

DROP TRIGGER IF EXISTS trg_payment_after_insert;
DROP TRIGGER IF EXISTS trg_payment_after_update;

DELIMITER $$

-- Trigger 2
CREATE TRIGGER trg_payment_after_insert
AFTER INSERT ON payment
FOR EACH ROW
BEGIN
    IF NEW.status = 'Paid' THEN
        -- add the amount to what has been paid
        UPDATE assignment
        SET paid_amount = paid_amount + NEW.amount
        WHERE assignment_id = NEW.assignment_id;

        -- fully paid: complete the assignment
        UPDATE assignment
        SET status = 'Completed', end_date = CURRENT_DATE
        WHERE assignment_id = NEW.assignment_id
          AND outstanding_amount = 0;

        -- fully paid: complete the project
        UPDATE project p
        JOIN assignment a ON a.project_id = p.project_id
        SET p.status = 'Completed'
        WHERE a.assignment_id = NEW.assignment_id
          AND a.outstanding_amount = 0;
    END IF;
END$$

-- Trigger 3
CREATE TRIGGER trg_payment_after_update
AFTER UPDATE ON payment
FOR EACH ROW
BEGIN
    IF OLD.status <> 'Paid' AND NEW.status = 'Paid' THEN
        UPDATE assignment
        SET paid_amount = paid_amount + NEW.amount
        WHERE assignment_id = NEW.assignment_id;

        UPDATE assignment
        SET status = 'Completed', end_date = CURRENT_DATE
        WHERE assignment_id = NEW.assignment_id
          AND outstanding_amount = 0;

        UPDATE project p
        JOIN assignment a ON a.project_id = p.project_id
        SET p.status = 'Completed'
        WHERE a.assignment_id = NEW.assignment_id
          AND a.outstanding_amount = 0;
    END IF;
END$$

DELIMITER ;