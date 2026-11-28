-- =====================================================
-- PUSL2019 IMR - AI Projects & Services Freelancing Platform
-- schema.sql  (MySQL 8.0.16+)
-- DRAFT: Chuthu's ER diagram must match these tables.
-- Run order: schema -> sample_data -> functions -> views -> procedures -> triggers
-- =====================================================

DROP DATABASE IF EXISTS ai_freelance_db;
CREATE DATABASE ai_freelance_db;
USE ai_freelance_db;

-- ---------- Freelancer ----------
CREATE TABLE freelancer (
    freelancer_id   INT AUTO_INCREMENT PRIMARY KEY,
    full_name       VARCHAR(100) NOT NULL,
    email           VARCHAR(120) NOT NULL UNIQUE,
    phone           VARCHAR(20),
    country         VARCHAR(60)  NOT NULL DEFAULT 'Sri Lanka',
    hourly_rate     DECIMAL(10,2) NOT NULL CHECK (hourly_rate > 0),
    bio             TEXT,
    joined_date     DATE NOT NULL DEFAULT (CURRENT_DATE),
    account_status  ENUM('Active','Suspended') NOT NULL DEFAULT 'Active'
);

-- ---------- Client / Organization ----------
CREATE TABLE client (
    client_id       INT AUTO_INCREMENT PRIMARY KEY,
    org_name        VARCHAR(120) NOT NULL,
    contact_name    VARCHAR(100) NOT NULL,
    email           VARCHAR(120) NOT NULL UNIQUE,
    phone           VARCHAR(20),
    country         VARCHAR(60)  NOT NULL DEFAULT 'Sri Lanka',
    joined_date     DATE NOT NULL DEFAULT (CURRENT_DATE),
    account_status  ENUM('Active','Suspended') NOT NULL DEFAULT 'Active'
);

-- ---------- AI Skill ----------
CREATE TABLE ai_skill (
    skill_id    INT AUTO_INCREMENT PRIMARY KEY,
    skill_name  VARCHAR(80) NOT NULL UNIQUE,
    category    ENUM('Machine Learning','Deep Learning','NLP','Computer Vision',
                     'Generative AI','Data Analytics') NOT NULL
);

-- ---------- AI Service ----------
CREATE TABLE ai_service (
    service_id    INT AUTO_INCREMENT PRIMARY KEY,
    service_name  VARCHAR(100) NOT NULL UNIQUE,
    category      ENUM('Machine Learning','Deep Learning','NLP','Computer Vision',
                       'Generative AI','Data Analytics') NOT NULL,
    base_price    DECIMAL(10,2) NOT NULL CHECK (base_price >= 0),
    description   VARCHAR(255)
);

-- ---------- Freelancer <-> Skill (M:N) ----------
CREATE TABLE freelancer_skill (
    freelancer_id    INT NOT NULL,
    skill_id         INT NOT NULL,
    proficiency      ENUM('Beginner','Intermediate','Expert') NOT NULL DEFAULT 'Intermediate',
    years_experience TINYINT NOT NULL DEFAULT 0 CHECK (years_experience >= 0),
    PRIMARY KEY (freelancer_id, skill_id),
    FOREIGN KEY (freelancer_id) REFERENCES freelancer(freelancer_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id)      REFERENCES ai_skill(skill_id)        ON DELETE CASCADE
);

-- ---------- Freelancer <-> Service (M:N) ----------
CREATE TABLE freelancer_service (
    freelancer_id  INT NOT NULL,
    service_id     INT NOT NULL,
    offered_price  DECIMAL(10,2) NOT NULL CHECK (offered_price >= 0),
    PRIMARY KEY (freelancer_id, service_id),
    FOREIGN KEY (freelancer_id) REFERENCES freelancer(freelancer_id) ON DELETE CASCADE,
    FOREIGN KEY (service_id)    REFERENCES ai_service(service_id)    ON DELETE CASCADE
);

-- ---------- Project ----------
CREATE TABLE project (
    project_id   INT AUTO_INCREMENT PRIMARY KEY,
    client_id    INT NOT NULL,
    service_id   INT NULL,
    title        VARCHAR(150) NOT NULL,
    description  TEXT,
    budget       DECIMAL(12,2) NOT NULL CHECK (budget > 0),
    posted_date  DATE NOT NULL DEFAULT (CURRENT_DATE),
    deadline     DATE NOT NULL,
    status       ENUM('Open','In Progress','Completed','Cancelled') NOT NULL DEFAULT 'Open',
    FOREIGN KEY (client_id)  REFERENCES client(client_id),
    FOREIGN KEY (service_id) REFERENCES ai_service(service_id) ON DELETE SET NULL,
    CHECK (deadline >= posted_date)
);

-- ---------- Project requirements (required skills, M:N) ----------
CREATE TABLE project_skill (
    project_id    INT NOT NULL,
    skill_id      INT NOT NULL,
    min_proficiency ENUM('Beginner','Intermediate','Expert') NOT NULL DEFAULT 'Intermediate',
    PRIMARY KEY (project_id, skill_id),
    FOREIGN KEY (project_id) REFERENCES project(project_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id)   REFERENCES ai_skill(skill_id)  ON DELETE CASCADE
);

-- ---------- Proposal ----------
CREATE TABLE proposal (
    proposal_id    INT AUTO_INCREMENT PRIMARY KEY,
    project_id     INT NOT NULL,
    freelancer_id  INT NOT NULL,
    bid_amount     DECIMAL(12,2) NOT NULL CHECK (bid_amount > 0),
    delivery_days  SMALLINT NOT NULL CHECK (delivery_days > 0),
    cover_letter   TEXT,
    submitted_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    status         ENUM('Pending','Accepted','Rejected','Withdrawn') NOT NULL DEFAULT 'Pending',
    UNIQUE (project_id, freelancer_id),   -- one proposal per freelancer per project
    FOREIGN KEY (project_id)    REFERENCES project(project_id)       ON DELETE CASCADE,
    FOREIGN KEY (freelancer_id) REFERENCES freelancer(freelancer_id)
);

-- ---------- Assignment (selected freelancer for a project) ----------
-- outstanding_amount is calculated automatically from agreed - paid
CREATE TABLE assignment (
    assignment_id      INT AUTO_INCREMENT PRIMARY KEY,
    project_id         INT NOT NULL UNIQUE,      -- one freelancer per project
    freelancer_id      INT NOT NULL,
    proposal_id        INT NULL,
    agreed_amount      DECIMAL(12,2) NOT NULL CHECK (agreed_amount > 0),
    paid_amount        DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (paid_amount >= 0),
    outstanding_amount DECIMAL(12,2) GENERATED ALWAYS AS (agreed_amount - paid_amount) STORED,
    start_date         DATE NOT NULL DEFAULT (CURRENT_DATE),
    end_date           DATE NULL,
    status             ENUM('Active','Completed','Cancelled') NOT NULL DEFAULT 'Active',
    FOREIGN KEY (project_id)    REFERENCES project(project_id),
    FOREIGN KEY (freelancer_id) REFERENCES freelancer(freelancer_id),
    FOREIGN KEY (proposal_id)   REFERENCES proposal(proposal_id) ON DELETE SET NULL,
    CHECK (paid_amount <= agreed_amount)
);

-- ---------- Payment ----------
CREATE TABLE payment (
    payment_id     INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id  INT NOT NULL,
    amount         DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    payment_date   DATE NOT NULL DEFAULT (CURRENT_DATE),
    method         ENUM('Bank Transfer','Card','PayPal','Cash') NOT NULL DEFAULT 'Bank Transfer',
    status         ENUM('Pending','Paid','Failed') NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (assignment_id) REFERENCES assignment(assignment_id)
);

-- ---------- Review (client reviews freelancer / freelancer reviews client) ----------
CREATE TABLE review (
    review_id      INT AUTO_INCREMENT PRIMARY KEY,
    assignment_id  INT NOT NULL,
    reviewer_type  ENUM('Client','Freelancer') NOT NULL,   -- who wrote it
    rating         TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment        VARCHAR(500),
    review_date    DATE NOT NULL DEFAULT (CURRENT_DATE),
    UNIQUE (assignment_id, reviewer_type),                 -- one review per side
    FOREIGN KEY (assignment_id) REFERENCES assignment(assignment_id) ON DELETE CASCADE
);

-- ---------- Complaint / Dispute (handled by admin) ----------
CREATE TABLE complaint (
    complaint_id  INT AUTO_INCREMENT PRIMARY KEY,
    project_id    INT NOT NULL,
    raised_by     ENUM('Client','Freelancer') NOT NULL,
    description   VARCHAR(500) NOT NULL,
    created_date  DATE NOT NULL DEFAULT (CURRENT_DATE),
    status        ENUM('Open','Under Review','Resolved') NOT NULL DEFAULT 'Open',
    FOREIGN KEY (project_id) REFERENCES project(project_id)
);
