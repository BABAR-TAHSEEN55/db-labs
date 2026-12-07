-- Mock data. Safe to re-run: it empties the three tables first.
truncate students, exam_score, projects restart identity;

insert into students (name, branch) values
    ('Aarav',  'CSE'),
    ('Diya',   'CSE'),
    ('Kabir',  'ECE'),
    ('Meera',  'ECE'),
    ('Rohan',  'MECH'),
    ('Sara',   'MECH'),
    ('Imran',  'CIVIL'),
    ('Ananya', 'CIVIL'),
    ('Vikram', 'CSE'),
    ('Zoya',   'ECE');

-- 10 students x 3 subjects x 3 months = 90 rows, scores 40-99
insert into exam_score (student_id, subject, score, exam_month)
select s.student_id,
       sub.subject,
       40 + (s.student_id * 17 + sub.n * 11 + m.n * 7) % 60,
       m.exam_month
from students s
cross join (values (1, 'Maths'), (2, 'Physics'), (3, 'DBMS')) as sub(n, subject)
cross join (values (1, 'January'), (2, 'February'), (3, 'March')) as m(n, exam_month)
order by s.student_id, m.n, sub.n;

-- one project per student, marks 50-99
insert into projects (student_id, title, marks)
select student_id,
       name || '''s ' || branch || ' project',
       50 + (student_id * 13) % 50
from students
order by student_id;
