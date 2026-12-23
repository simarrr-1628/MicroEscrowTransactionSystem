INSERT INTO users (uname, email, phno, user_type)
VALUES
('Aarav Deshmukh',    'client01.new@example.com', '9000001001', 'client'),
('Diya Shah',         'client02.new@example.com', '9000001002', 'client'),
('Kabir Nair',        'client03.new@example.com', '9000001003', 'client'),
('Ananya Joshi',      'client04.new@example.com', '9000001004', 'client'),
('Vihaan Kulkarni',   'client05.new@example.com', '9000001005', 'client'),
('Meera Patil',       'client06.new@example.com', '9000001006', 'client'),
('Rohan Bhosale',     'client07.new@example.com', '9000001007', 'client'),
('Saanvi Rao',        'client08.new@example.com', '9000001008', 'client'),
('Aditya More',       'client09.new@example.com', '9000001009', 'client'),
('Isha Chavan',       'client10.new@example.com', '9000001010', 'client'),
('Neel Shah',         'client11.new@example.com', '9000001011', 'client'),
('Tara Mehta',        'client12.new@example.com', '9000001012', 'client'),

('Ishita Kulkarni',   'freelancer01.new@example.com', '9000001013', 'freelancer'),
('Omkar Patil',       'freelancer02.new@example.com', '9000001014', 'freelancer'),
('Kavya Desai',       'freelancer03.new@example.com', '9000001015', 'freelancer'),
('Siddharth Rao',     'freelancer04.new@example.com', '9000001016', 'freelancer'),
('Nisha More',        'freelancer05.new@example.com', '9000001017', 'freelancer'),
('Yash Shah',         'freelancer06.new@example.com', '9000001018', 'freelancer'),
('Riya Nair',         'freelancer07.new@example.com', '9000001019', 'freelancer'),
('Arjun Bhosale',     'freelancer08.new@example.com', '9000001020', 'freelancer'),
('Pooja Joshi',       'freelancer09.new@example.com', '9000001021', 'freelancer'),
('Kunal Mehta',       'freelancer10.new@example.com', '9000001022', 'freelancer'),
('Sneha Chavan',      'freelancer11.new@example.com', '9000001023', 'freelancer'),
('Manav Deshmukh',    'freelancer12.new@example.com', '9000001024', 'freelancer'),

('Devendra Joshi',    'admin01.new@example.com', '9000001025', 'admin'),
('Madhura Kulkarni',  'admin02.new@example.com', '9000001026', 'admin'),
('Pranav Patil',      'admin03.new@example.com', '9000001027', 'admin'),
('Radhika Shah',      'admin04.new@example.com', '9000001028', 'admin'),
('Soham Nair',        'admin05.new@example.com', '9000001029', 'admin'),
('Aditi Desai',       'admin06.new@example.com', '9000001030', 'admin'),
('Nikhil Rao',        'admin07.new@example.com', '9000001031', 'admin'),
('Pallavi More',      'admin08.new@example.com', '9000001032', 'admin'),
('Harsh Bhosale',     'admin09.new@example.com', '9000001033', 'admin'),
('Snehal Mehta',      'admin10.new@example.com', '9000001034', 'admin'),
('Akshay Chavan',     'admin11.new@example.com', '9000001035', 'admin'),
('Mitali Nair',       'admin12.new@example.com', '9000001036', 'admin');


INSERT INTO client (c_name, uid)
SELECT u.uname, u.uid
FROM users AS u
WHERE u.user_type = 'client'
  AND u.email IN (
    'client01.new@example.com',
    'client02.new@example.com',
    'client03.new@example.com',
    'client04.new@example.com',
    'client05.new@example.com',
    'client06.new@example.com',
    'client07.new@example.com',
    'client08.new@example.com',
    'client09.new@example.com',
    'client10.new@example.com',
    'client11.new@example.com',
    'client12.new@example.com'
  );


  INSERT INTO freelancer
(uid, specifications, experience, costing, portfolio_url, rating)
SELECT
    u.uid,
    CASE u.email
        WHEN 'freelancer01.new@example.com' THEN 'Full Stack Web Developer'
        WHEN 'freelancer02.new@example.com' THEN 'UI/UX Designer'
        WHEN 'freelancer03.new@example.com' THEN 'Mobile App Developer'
        WHEN 'freelancer04.new@example.com' THEN 'Frontend React Developer'
        WHEN 'freelancer05.new@example.com' THEN 'Backend Node.js Developer'
        WHEN 'freelancer06.new@example.com' THEN 'WordPress Developer'
        WHEN 'freelancer07.new@example.com' THEN 'Python Django Developer'
        WHEN 'freelancer08.new@example.com' THEN 'Digital Marketing Specialist'
        WHEN 'freelancer09.new@example.com' THEN 'Data Analyst'
        WHEN 'freelancer10.new@example.com' THEN 'SEO Content Writer'
        WHEN 'freelancer11.new@example.com' THEN 'Cloud and DevOps Engineer'
        WHEN 'freelancer12.new@example.com' THEN 'Java Developer'
    END,
    CASE u.email
        WHEN 'freelancer01.new@example.com' THEN 3.0
        WHEN 'freelancer02.new@example.com' THEN 2.0
        WHEN 'freelancer03.new@example.com' THEN 4.0
        WHEN 'freelancer04.new@example.com' THEN 2.5
        WHEN 'freelancer05.new@example.com' THEN 3.5
        WHEN 'freelancer06.new@example.com' THEN 2.0
        WHEN 'freelancer07.new@example.com' THEN 4.0
        WHEN 'freelancer08.new@example.com' THEN 3.0
        WHEN 'freelancer09.new@example.com' THEN 2.5
        WHEN 'freelancer10.new@example.com' THEN 2.0
        WHEN 'freelancer11.new@example.com' THEN 5.0
        WHEN 'freelancer12.new@example.com' THEN 3.5
    END,
    CASE u.email
        WHEN 'freelancer01.new@example.com' THEN 2500.00
        WHEN 'freelancer02.new@example.com' THEN 1800.00
        WHEN 'freelancer03.new@example.com' THEN 3000.00
        WHEN 'freelancer04.new@example.com' THEN 2000.00
        WHEN 'freelancer05.new@example.com' THEN 2800.00
        WHEN 'freelancer06.new@example.com' THEN 1500.00
        WHEN 'freelancer07.new@example.com' THEN 2700.00
        WHEN 'freelancer08.new@example.com' THEN 2200.00
        WHEN 'freelancer09.new@example.com' THEN 2400.00
        WHEN 'freelancer10.new@example.com' THEN 1600.00
        WHEN 'freelancer11.new@example.com' THEN 3500.00
        WHEN 'freelancer12.new@example.com' THEN 2900.00
    END,
    CONCAT(
        'https://portfolio.example/',
        SUBSTRING_INDEX(u.email, '@', 1)
    ),
    CASE u.email
        WHEN 'freelancer01.new@example.com' THEN 4.70
        WHEN 'freelancer02.new@example.com' THEN 4.50
        WHEN 'freelancer03.new@example.com' THEN 4.80
        WHEN 'freelancer04.new@example.com' THEN 4.60
        WHEN 'freelancer05.new@example.com' THEN 4.40
        WHEN 'freelancer06.new@example.com' THEN 4.30
        WHEN 'freelancer07.new@example.com' THEN 4.75
        WHEN 'freelancer08.new@example.com' THEN 4.55
        WHEN 'freelancer09.new@example.com' THEN 4.65
        WHEN 'freelancer10.new@example.com' THEN 4.35
        WHEN 'freelancer11.new@example.com' THEN 4.90
        WHEN 'freelancer12.new@example.com' THEN 4.72
    END
FROM users AS u
WHERE u.user_type = 'freelancer'
  AND u.email IN (
    'freelancer01.new@example.com',
    'freelancer02.new@example.com',
    'freelancer03.new@example.com',
    'freelancer04.new@example.com',
    'freelancer05.new@example.com',
    'freelancer06.new@example.com',
    'freelancer07.new@example.com',
    'freelancer08.new@example.com',
    'freelancer09.new@example.com',
    'freelancer10.new@example.com',
    'freelancer11.new@example.com',
    'freelancer12.new@example.com'
  );


INSERT INTO admin (a_id, a_phno)
SELECT u.uid, u.phno
FROM users AS u
WHERE u.user_type = 'admin'
  AND u.email IN (
    'admin01.new@example.com',
    'admin02.new@example.com',
    'admin03.new@example.com',
    'admin04.new@example.com',
    'admin05.new@example.com',
    'admin06.new@example.com',
    'admin07.new@example.com',
    'admin08.new@example.com',
    'admin09.new@example.com',
    'admin10.new@example.com',
    'admin11.new@example.com',
    'admin12.new@example.com'
  );


  INSERT INTO contract
(f_id, client_id, c_details, c_duration, budget, start_date, end_date)
SELECT
    f.f_id,
    cl.client_id,
    d.c_details,
    d.c_duration,
    d.budget,
    d.start_date,
    d.end_date
FROM (
    SELECT
        'client01.new@example.com' AS client_email,
        'freelancer01.new@example.com' AS freelancer_email,
        'NEW2026-01 - E-commerce website development' AS c_details,
        30 AS c_duration, 30000.00 AS budget,
        '2026-06-01' AS start_date, '2026-07-01' AS end_date

    UNION ALL SELECT
        'client02.new@example.com', 'freelancer02.new@example.com',
        'NEW2026-02 - Company website UI design',
        30, 45000.00, '2026-06-03', '2026-07-03'

    UNION ALL SELECT
        'client03.new@example.com', 'freelancer03.new@example.com',
        'NEW2026-03 - Mobile application development',
        30, 60000.00, '2026-06-05', '2026-07-05'

    UNION ALL SELECT
        'client04.new@example.com', 'freelancer04.new@example.com',
        'NEW2026-04 - Responsive business website',
        30, 35000.00, '2026-06-07', '2026-07-07'

    UNION ALL SELECT
        'client05.new@example.com', 'freelancer05.new@example.com',
        'NEW2026-05 - Backend API development',
        30, 50000.00, '2026-06-09', '2026-07-09'

    UNION ALL SELECT
        'client06.new@example.com', 'freelancer06.new@example.com',
        'NEW2026-06 - WordPress website development',
        30, 40000.00, '2026-06-11', '2026-07-11'

    UNION ALL SELECT
        'client07.new@example.com', 'freelancer07.new@example.com',
        'NEW2026-07 - Python web application',
        30, 55000.00, '2026-06-13', '2026-07-13'

    UNION ALL SELECT
        'client08.new@example.com', 'freelancer08.new@example.com',
        'NEW2026-08 - Digital marketing campaign',
        30, 70000.00, '2026-06-15', '2026-07-15'

    UNION ALL SELECT
        'client09.new@example.com', 'freelancer09.new@example.com',
        'NEW2026-09 - Business analytics dashboard',
        30, 45000.00, '2026-06-17', '2026-07-17'

    UNION ALL SELECT
        'client10.new@example.com', 'freelancer10.new@example.com',
        'NEW2026-10 - SEO content development',
        30, 25000.00, '2026-06-19', '2026-07-19'

    UNION ALL SELECT
        'client11.new@example.com', 'freelancer11.new@example.com',
        'NEW2026-11 - Cloud deployment project',
        30, 80000.00, '2026-06-21', '2026-07-21'

    UNION ALL SELECT
        'client12.new@example.com', 'freelancer12.new@example.com',
        'NEW2026-12 - Java application development',
        30, 65000.00, '2026-06-23', '2026-07-23'
) AS d
JOIN users AS cu
    ON cu.email = d.client_email
JOIN client AS cl
    ON cl.uid = cu.uid
JOIN users AS fu
    ON fu.email = d.freelancer_email
JOIN freelancer AS f
    ON f.uid = fu.uid;

INSERT INTO milestone
(c_id, status, approval, due_date,
 no_of_subtask, completed_subtask, amount)
SELECT
    c.c_id,
    'complete',
    'verified',
    c.end_date,
    1,
    1,
    c.budget
FROM contract AS c
WHERE c.c_details LIKE 'NEW2026-%';

INSERT INTO subtask
(milestone_id, description, is_completed)
SELECT
    m.milestone_id,
    CONCAT('Completed deliverable for ', c.c_details),
    TRUE
FROM milestone AS m
JOIN contract AS c
    ON c.c_id = m.c_id
WHERE c.c_details LIKE 'NEW2026-%';

INSERT INTO transactions
(t_type, t_amount, t_status, t_date,
 c_id, uid, milestone_id)
SELECT
    CASE MOD(c.c_id, 2)
        WHEN 0 THEN 'NEFT'
        ELSE 'online'
    END,
    m.amount,
    'complete',
    CONCAT(c.end_date, ' 16:00:00'),
    c.c_id,
    cl.uid,
    m.milestone_id
FROM contract AS c
JOIN client AS cl
    ON cl.client_id = c.client_id
JOIN milestone AS m
    ON m.c_id = c.c_id
WHERE c.c_details LIKE 'NEW2026-%';

COMMIT;




