-- List all students with their marks
select student_name, subject_name, marks from students join marks on students.student_id = marks.student_id join subjects on subjects.subject_id = marks.subject_id;

-- Average marks per students
select student_name, avg(marks) as avg_marks from students join marks on students.student_id = marks.student_id group by student_name;

-- Top 3 students
select student_name, avg(marks) as avg_marks from students join marks on students.student_id = marks.student_id group by student_name order by avg_marks desc limit 3;

-- Subject-wise average marks
select subject_name, avg(marks) as avg_marks from subjects join marks on subjects.subject_id = marks.subject_id group by subject_name;

-- students whose average marks are above the overall class average
select student_name, avg(marks) as avg_marks from students join marks on students.student_id = marks.student_id group by student_name having avg(marks) > (select avg(marks) from marks);