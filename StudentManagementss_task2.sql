use StudentsManagementss;
create table courses (
id int primary key,
name varchar(50)
);
create table enrollments (
student_id int,
course_id int,
grade int,
foreign key (student_id) references student(StudentID),
foreign key (course_id) references courses(id)
);
insert into courses values
(1,'Math'),
(2,'Science'),
(3,'English');
insert into enrollments values
(1,1,95),
(1,2,75),
(2,1,48),
(2,2,82),
(3,1,61),
(3,2,50),
(4,1,79),
(4,2,91),
(5,1,87),
(5,2,54);
select s.name, s.name as course_name from enrollments e 
join student s on e.student_id = s.StudentID
join courses c on e.course_id = c.id;
select c.name as course_name , avg(e.grade) as avg_grade from enrollments e 
join courses c on e.course_id = c.id
group by c.name;
select s.name, avg(e.grade) as avg_grade from enrollments e
join student s on e.student_id = s.StudentID
group by s.name
order by avg_grade desc limit 3;
select count(*) as failed_students from enrollments Where grade < 40;