drop table if exists courses cascade;
drop table if exists students;

create table if not exists courses(
	cours_id serial primary key,
	cours_name varchar(50),
	teacher varchar(50)
);

create table if not exists students(
	student_id serial primary key,
	full_name varchar(100),
	age int,
	score int,
	cours_id int references courses(cours_id)
);

insert into courses(cours_name, teacher) values
('Python', 'Aliyev'),
('Frontend', 'Karimova'),
('Backend', 'Usmonov');

insert into students(full_name, age, score, cours_id) values
('Ali Valiyev', 16, 85, 1),
('Hasan Husanov', 17, 90, 1),
('Madina Karimova', 16, 75, 2),
('Dilshod Akramov', 18, 88, 2),
('Aziza Qodirova', 17, NULL, 3),
('Jasur Tursunov', 19, 92, NULL);

select full_name as ism, score as ball from students;

select *from students
where age>16
order by score desc;

select *from students
order by score desc
limit 3
offset 1;

select *from students
order by score desc
limit 2
offset 1;

select*from students
fetch first 2 row only;

select* from students
where cours_id in (1,3); 

select*from students
where score between 80 and 90
order by score desc;

select cours_name, teacher, full_name, age, score from students 
join courses on courses.cours_id=students.cours_id
where full_name like 'A%' ;

select cours_name, teacher, full_name, age, score from students 
join courses on courses.cours_id=students.cours_id
where score is null ;

select cours_name, count(full_name) from students 
join courses on courses.cours_id=students.cours_id
group by cours_name;

select cours_name, count(full_name) from students 
join courses on courses.cours_id=students.cours_id
group by cours_name
having count(full_name)>=2;

select cours_name,full_name from students 
join courses on courses.cours_id=students.cours_id;