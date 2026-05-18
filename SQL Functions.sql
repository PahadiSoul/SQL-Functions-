Create database school;
use school;
create table Student_performance (
Student_id int primary key,
name varchar(50),
course varchar (50),
score int,
attendance int,
mentor varchar(50),
join_date date,
city varchar (50));

Insert into Student_performance (Student_id,name,course,score,attendance,mentor,join_date,city)
Values
(101, 'Aarav Mehta' ,'Data science', 88 ,92,'Dr.sharma', '2023-06-12', 'Mumabai'),
(102,'Riya Singh','Data science',76,85,'Dr.sharma', '2023-07-01', 'Delhi'),
(103,'Kabir khanna','Phyton',91,96, 'Ms. Nair', '2023-06-20', 'Mumbai'),
(104,'Tannvi patel','SQl',84,89,'Mr. Iyer', '2023-05-30', 'Bengaluru'),
(105,'Ayesha khan','Phyton',67,81,'Ms. Nair', '2023-07-10', 'Hyderabad'),
(106,'Dev Sharma','SQL',73,78,'Mr.Iyer', '2023-05-28', 'Pune'),
(107,'Arjun Verma','Tableau',95,98,'Ms. Kapoor', '2023-06-15', 'Delhi'),
(108,'Meera pillai','Tableau',82,87,'Ms. Kapoor', '2023-06-18', 'Kochi'),
(109,'Nikhil rao','Data science',79,82,'Dr.sharma', '2023-07-05', 'Chennai'),
(110,'Priya Desai','SQl',92,94,'Mr. Iyer', '2023-05-27', 'Bengaluru'),
(111,'Siddhrath jain','Phyton',85,90,'Ms. Nair', '2023-07-10', 'Mumabai'),
(112,'Sneha kulkarni','Tableau',74,83,'Ms. Kapoor', '2023-06-15', 'Pune'),
(113,'Rohan gupta','SQl',89,91,'Mr. Iyer', '2023-05-27', 'Delhi'),
(114,'Ishita joshi','Data science',93,97,'Dr.sharma', '2023-07-01', 'Bengaluru'),
(115,'Yuvraj rao','Phyton',71,84,'Ms. Nair', '2023-07-10', 'Hyderabad');

/* Question 1 : Create a ranking of students based on score (highest first).*/

SELECT 
    name,
    score,
    RANK() OVER (ORDER BY score DESC) AS ranking
FROM Student_performance;

/*Question 2 : Show each student's score and the previous student’s score (based on score order).*/

SELECT 
    name,
    score,
    LAG(score) OVER (ORDER BY score DESC) AS previous_score
FROM Student_performance;

/*Question 3 : Convert all student names to uppercase and extract the month name from join_date.*/

SELECT 
    UPPER(name) AS student_name,
    MONTHNAME(join_date) AS join_month
FROM Student_performance;

/*Question 4 : Show each student's name and the next student’s attendance (ordered by attendance).*/

SELECT 
    name,
    attendance,
    LEAD(attendance) OVER (ORDER BY attendance) AS next_attendance
FROM Student_performance;

/*Question 5 : Assign students into 4 performance groups using NTILE().*/

SELECT 
    name,
    score,
    NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM Student_performance;

/*Question 6 : For each course, assign a row number based on attendance (highest first).*/

SELECT 
    name,
    course,
    attendance,
    ROW_NUMBER() OVER (
        PARTITION BY course
        ORDER BY attendance DESC
    ) AS row_num
FROM Student_performance;

/*Question 7 : Calculate the number of days each student has been enrolled (from join_date to today).
(Assume current date = '2025-01-01')*/

SELECT 
    name,
    join_date,
    DATEDIFF('2025-01-01', join_date) AS enrolled_days
FROM Student_performance;

/*Question 8 : Format join_date as “Month Year” (e.g., “June 2023”).*/

SELECT 
    name,
    DATE_FORMAT(join_date, '%M %Y') AS formatted_date
FROM Student_performance;

/*Question 9 : Replace the city ‘Mumbai’ with ‘MUM’ for display purposes.*/

SELECT 
    name,
    REPLACE(city, 'Mumbai', 'MUM') AS city
FROM Student_performance;

/*Question 10 : For each course, find the highest score using FIRST_VALUE().*/
SELECT 
    name,
    course,
    score,
    FIRST_VALUE(score) OVER (
        PARTITION BY course
        ORDER BY score DESC
    ) AS highest_score
FROM Student_performance;
