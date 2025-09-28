 //Identify all the undergraduate students and display their id, gender and course 
//name.

SELECT STUDENT_ID,GENDER,COURSE_NAME 
FROM STUDENT
WHERE EDUCATION_LEVEL = 'Undergraduate';

-- 2)Fetch details of female students who spent over 300 mins on videos and have 
---high possibility of dropping out
SELECT *
FROM STUDENT
where GENDER = 'Female' AND TIME_SPENT_ON_VIDEOS > 300 AND DROPOUT_LIKELIHOOD = TRUE;


--3) Identify students who have either taken Machine Learning or Data Science 
--course and have at least attempted couple of quiz or have scored over 60 in 
--quiz. Sort data based on least forum participation

SELECT *
FROM STUDENT
WHERE COURSE_NAME in ('Data Science','Machine Learning')
AND (QUIZ_ATTEMPTS >1 OR QUIZ_SCORES >60)
order by FORUM_PARTICIPATION DESC;


 -- 4)How many students prefer learning through visuals
 SELECT count(*)
 FROM STUDENT
 WHERE LEARNING_STYLE = 'Visual';

  --5What is the minimum and maximum exam score by students with the highest 
--assignment completion rate?

SELECT min(FINAL_EXAM_SCORE), max(FINAL_EXAM_SCORE)
FROM STUDENT
WHERE ASSIGNMENT_COMPLETION_RATE = (SELECT max(ASSIGNMENT_COMPLETION_RATE) from STUDENT);




What is the average age of all Postgraduate or Undergraduate female students 
who took Cybersecurity course and either had High engagement level or preferred learning through writing or actively participated in at-least 20 forums. return whole number.

SELECT avg(AGE),round((avg(AGE)),1),split_part(avg(AGE),'.',1)
from STUDENT
Where GENDER = 'Female'
AND COURSE_NAME = 'Cybersecurity'
AND (ENGAGEMENT_LEVEL = 'High' 
    OR LEARNING_STYLE LIkE '%writing%'
    OR FORUM_PARTICIPATION >= 20)

  Identify all the male postgraduate student or female undergraduate student 
with final score over 90. Output should contains 2 columns, 1 with the student 
id and second column should indicate male postgraduate student as "Master 
degree" and female undergraduate student as "Bachelor degree"

SELECT STUDENT_ID,case when gender = 'Male' then 'Master degree' else 'Bachelor degree' end
FROM STUDENT
WHERE (GENDER = 'male' AND EDUCATION_LEVEL = 'Postgraduate' AND FINAL_EXAM_SCORE >90)
    OR
    (GENDER = 'Female' AND EDUCATION_LEVEL = 'Undergraduate'AND FINAL_EXAM_SCORE >90)
Order by student_id;
    
  select student_id, case when gender = 'Male' then 'Master degree' else 'Bachelor degree' end as degree
    from student
    where (gender = 'Male' and education_level = 'Postgraduate' and final_exam_score > 90)
        or (gender = 'Female' and education_level = 'Undergraduate' and final_exam_score > 90)
    order by student_id;


 What is the average time spent on watching videos based on education level? 
Consider only those students whose age is a even number. Round the value to 
a single decimal point.

SELECT EDUCATION_Level,ROUND(avg(time_spent_on_videos))
FROM STUDENT
WHERE AGE%2 = 0
GROUP BY EDUCATION_LEVEL


 Identify the most popular male and female student among teachers. Popularity 
is based on students scoring the hight exam score and highest 
assignment_completion_rate.
 select *
    from student
    where (gender = 'Male'
        and final_exam_score = (select max(final_exam_score) from student where gender='Male')
        and assignment_completion_rate = (select max(assignment_completion_rate) from student where                gender='Male'))
    or (gender = 'Female'
        and final_exam_score = (select max(final_exam_score) from student where gender='Female')
        and assignment_completion_rate = (select max(assignment_completion_rate) from student where                gender='Female')) ;

How many male, female and other students have never participated in a forum 
with bare minimun quiz attempts and have low engagement level. Result 
should be 3 columns, 1 each for each gender

SELECT sum(CASE when GENDER = 'Male' then 1 else 0 end) as male,
        Sum(CASE when GENDER = 'Female' then 1 else 0 end) as Female,
        SUM(CASE when GENDER = 'Other' then 1 else 0 end) as Other
From STUDENT
WHERE FORUM_PARTICIPATION = 0
AND QUIZ_ATTEMPTS = (SELECT min(QUIZ_ATTEMPTS) from STUDENT)
AND ENGAGEMENT_LEVEL = 'Low'


How many students have taken python, machine learning and data science 
course?


select COURSE_NAME,COUNT(STUDENT_ID)
From student
where COURSE_NAME in ('Python Basics','Machine Learning','Data Science')
GROUP by COURSE_NAME;


 Identify the courses that are taken by more than 2000 students.

SELECT COURSE_NAME,COUNT(STUDENT_ID)
FROM STUDENT
GROUP BY COURSE_NAME
HAVING COUNT(STUDENT_ID) > 2000;


What is the preferred course and learning style of students over 40 yrs of age

SELECT COURSE_NAME ,LEARNING_STYLE
FROM STUDENT
WHERE AGE > 40
GROUP BY COURSE_NAME ,LEARNING_STYLE
order by COURSE_NAME,LEARNING_STYLE DESC
limit 1;
