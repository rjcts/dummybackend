-- Sample Users (Admin and Policyholder)
INSERT INTO users (email, password, role, policyholder_id, first_name, last_name, phone, is_active, created_at, updated_at) VALUES
('admin@claimwise.com', 'admin123', 'ADMIN', NULL, 'Admin', 'User', '9876543210', TRUE, NOW(), NOW()),
('john.doe@example.com', 'password123', 'POLICYHOLDER', 'CW-2025-0001', 'John', 'Doe', '9876543211', TRUE, NOW(), NOW()),
('jane.smith@example.com', 'password123', 'POLICYHOLDER', 'CW-2025-0002', 'Jane', 'Smith', '9876543212', TRUE, NOW(), NOW());

-- Sample Rules
INSERT INTO policy_rules (rule_code, rule_name, description, rule_type, rule_condition, is_active, created_at, updated_at) VALUES
('RULE001', 'Age Limit Check', 'Policyholder age must be between min and max age', 'ELIGIBILITY', 'age >= minAge AND age <= maxAge', TRUE, NOW(), NOW()),
('RULE002', 'Pre-existing Condition', 'Claims for pre-existing conditions not covered in first 2 years', 'EXCLUSION', 'claimDate - policyStartDate < 730 AND hasPreExistingCondition', TRUE, NOW(), NOW()),
('RULE003', 'Maximum Coverage Limit', 'Claim amount cannot exceed policy coverage amount', 'LIMIT', 'claimAmount <= coverageAmount', TRUE, NOW(), NOW()),
('RULE004', 'Room Rent Limit', 'Room rent limited to 1% of sum insured per day', 'LIMIT', 'roomRent <= (coverageAmount * 0.01)', TRUE, NOW(), NOW()),
('RULE005', 'Waiting Period', 'No claims allowed in first 30 days except accidental', 'EXCLUSION', 'claimDate - policyStartDate < 30 AND claimType != ACCIDENTAL', TRUE, NOW(), NOW());

-- Sample Policies
INSERT INTO policies (policy_number, policy_name, policy_type, coverage_amount, premium_amount, description, benefits, exclusions, min_age, max_age, policy_term, is_active, created_at, updated_at) VALUES
('POL-12345678', 'Individual Health Insurance', 'INDIVIDUAL', 500000.00, 12000.00, 'Comprehensive health coverage for individuals', 'Hospitalization, Day care procedures, Pre and post hospitalization', 'Cosmetic surgery, Self-inflicted injuries', 18, 65, 1, TRUE, NOW(), NOW()),
('POL-23456789', 'Family Floater Plan', 'FAMILY', 1000000.00, 24000.00, 'Health insurance for entire family', 'Hospitalization, Maternity benefits, New born baby cover', 'War injuries, Nuclear radiation', 18, 70, 1, TRUE, NOW(), NOW()),
('POL-34567890', 'Senior Citizen Health Plan', 'SENIOR_CITIZEN', 300000.00, 18000.00, 'Specialized plan for senior citizens', 'Pre-existing diseases covered, AYUSH treatment', 'Dental treatment, Eye treatment', 60, 80, 1, TRUE, NOW(), NOW()),
('POL-45678901', 'Critical Illness Plan', 'CRITICAL_ILLNESS', 2000000.00, 30000.00, 'Coverage for critical illnesses', 'Cancer, Heart attack, Stroke, Kidney failure', 'Minor ailments, OPD treatment', 25, 65, 1, TRUE, NOW(), NOW());

-- Map Rules to Policies
INSERT INTO policy_rule_mappings (policy_id, rule_id, is_active, created_at, updated_at) VALUES
(1, 1, TRUE, NOW(), NOW()),
(1, 2, TRUE, NOW(), NOW()),
(1, 3, TRUE, NOW(), NOW()),
(2, 1, TRUE, NOW(), NOW()),
(2, 3, TRUE, NOW(), NOW()),
(2, 4, TRUE, NOW(), NOW()),
(3, 1, TRUE, NOW(), NOW()),
(3, 3, TRUE, NOW(), NOW()),
(3, 5, TRUE, NOW(), NOW()),
(4, 1, TRUE, NOW(), NOW()),
(4, 2, TRUE, NOW(), NOW()),
(4, 3, TRUE, NOW(), NOW());
