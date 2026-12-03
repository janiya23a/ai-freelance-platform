USE ai_freelance_db;

DROP VIEW IF EXISTS v_freelancer_project_summary;
DROP VIEW IF EXISTS v_project_payment_summary;
DROP VIEW IF EXISTS v_client_project_summary;

CREATE VIEW v_freelancer_project_summary AS
SELECT f.freelancer_id,
       f.full_name,
       COUNT(a.assignment_id) AS total_projects,
       IFNULL(SUM(a.status = 'Completed'), 0) AS completed_projects,
       IFNULL(SUM(a.paid_amount), 0) AS total_earned
FROM freelancer f
LEFT JOIN assignment a ON a.freelancer_id = f.freelancer_id
GROUP BY f.freelancer_id, f.full_name;

CREATE VIEW v_project_payment_summary AS
SELECT p.project_id,
       p.title,
       c.org_name AS client,
       f.full_name AS freelancer,
       p.status AS project_status,
       a.agreed_amount,
       a.paid_amount,
       a.outstanding_amount
FROM project p
JOIN client c ON c.client_id = p.client_id
JOIN assignment a ON a.project_id = p.project_id
JOIN freelancer f ON f.freelancer_id = a.freelancer_id;

CREATE VIEW v_client_project_summary AS
SELECT c.client_id,
       c.org_name,
       COUNT(p.project_id) AS total_projects,
       IFNULL(SUM(p.status = 'Open'), 0) AS open_projects,
       IFNULL(SUM(p.status = 'In Progress'), 0) AS in_progress_projects,
       IFNULL(SUM(p.status = 'Completed'), 0) AS completed_projects,
       IFNULL(SUM(p.budget), 0) AS total_budget
FROM client c
LEFT JOIN project p ON p.client_id = c.client_id
GROUP BY c.client_id, c.org_name;
