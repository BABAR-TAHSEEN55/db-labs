-- migrate:up
create table if not exists students (
    student_id serial primary key,
    name text not null,
    branch text not null
);

create table if not exists exam_score (
    score_id serial primary key,
    student_id int not null references students(student_id),
    subject text not null,
    score int not null check (score between 0 and 100),
    exam_month text not null
);

create table if not exists projects_bak (
    project_id serial primary key,
    student_id int not null references students(student_id),
    title text not null,
    marks int not null check (marks between 0 and 100)
);

-- migrate:down
drop table if exists projects_bak;
drop table if exists exam_score;
drop table if exists students;
