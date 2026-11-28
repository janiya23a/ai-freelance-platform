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