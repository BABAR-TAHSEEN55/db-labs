-- migrate:up

WITH inserted_users AS (
    INSERT INTO users (email, full_name, password_auth) VALUES
    ('john@example.com', 'John Doe', 'hash1'),
    ('jane@example.com', 'Jane Smith', 'hash2'),
    ('bob@example.com', 'Bob Wilson', 'hash3'),
    ('alice@example.com', 'Alice Brown', 'hash4')
    RETURNING id, email
),

inserted_profiles AS (
    INSERT INTO user_profiles (user_id, avatar_url, bio, phone)
    SELECT
        id,
        'https://example.com/avatar' || row_number() OVER () || '.jpg',
        CASE
            WHEN email LIKE 'john%' THEN 'Project Manager with 5 years experience'
            WHEN email LIKE 'jane%' THEN 'Senior Developer'
            WHEN email LIKE 'bob%' THEN 'UX Designer'
            ELSE 'Business Analyst'
        END,
        '+123456789' || row_number() OVER ()
    FROM inserted_users
),

-- Seed projects
inserted_projects AS (
    INSERT INTO projects (name, description, status, owner_id)
    SELECT
        unnest(ARRAY[
            'Website Redesign',
            'Mobile App Development',
            'Database Migration'
        ]),
        unnest(ARRAY[
            'Complete overhaul of company website',
            'New mobile app for customers',
            'Migrate legacy database to new system'
        ]),
        unnest(ARRAY[
            'active'::project_status,
            'active'::project_status,
            'active'::project_status
        ]),
        (SELECT id FROM inserted_users WHERE email = 'john@example.com')
    RETURNING id, name
),

inserted_tasks AS (
    INSERT INTO tasks (project_id, title, priority, status, due_date, assigned_to)
    SELECT p.id, t.title, t.priority, t.status::task_status, t.due_date::date, u.id
    FROM (VALUES
        ('Website Redesign', 'Design homepage',     2, 'in_progress', '2027-01-15', 'bob@example.com'),
        ('Website Redesign', 'Set up hosting',      3, 'pending',     '2027-01-30', 'jane@example.com'),
        ('Mobile App Development', 'Gather requirements', 1, 'completed',   '2026-12-01', 'alice@example.com'),
        ('Mobile App Development', 'Build login screen',  4, 'pending',     '2027-02-10', 'jane@example.com'),
        ('Database Migration',   'Verify row counts',   5, 'completed',   '2026-11-20', 'john@example.com')
    ) AS t (project_name, title, priority, status, due_date, email)
    JOIN inserted_projects AS p ON p.name = t.project_name
    JOIN inserted_users AS u ON u.email = t.email
)

INSERT INTO project_members (project_id, user_id, role)
SELECT p.id, u.id, m.role::member_role
FROM (VALUES
    ('Website Redesign', 'john@example.com',  'owner'),
    ('Website Redesign', 'bob@example.com',   'member'),
    ('Website Redesign', 'jane@example.com',  'member'),
    ('Mobile App Development', 'jane@example.com',  'owner'),
    ('Mobile App Development', 'alice@example.com', 'member'),
    ('Database Migration',   'john@example.com',  'owner')
) AS m (project_name, email, role)
JOIN inserted_projects AS p ON p.name = m.project_name
JOIN inserted_users AS u ON u.email = m.email;

-- migrate:down

TRUNCATE TABLE project_members, tasks, projects, user_profiles, users;
