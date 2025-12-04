--Focus only on the first 15 rows (StudentID 1-15). Calculate a new column called 'CalcScore':
--If the student is 'male' the score is (mathScore - 10). 
--If the student is 'female' the score is (mathScore + 10).
--What is the sum (SUM) of the CalcScore column for all 15 rows?

select sum(case
		when Gender='male' then (mathScore-10) else (mathScore+10) end ) as CalcScore
from(
select s.Gender as Gender,
		s.mathScore as mathScore,
		row_number()over(order by s.studentid) as rn
from student s
)a
where rn<=15




/*Of the students with IDs between 20 and 30 (inclusive),
find the student who received the second highest writing score (writingScore).
What is this score?*/

select s.StudentID,s.writingScore,RANK()over(order by s.writingScore desc) as [rank]
from student s
where s.StudentID between 20 and 30

---

select  s.StudentID, s.Gender, s.mathScore,s.readingScore
from student s
where s.mathScore>90 and s.Gender='male' and s.readingScore<90
order by s.mathScore,s.readingScore


/*
Look at IDs 40 through 50 (inclusive). 
What is the desired COUNT of students whose highest score among the three (Math, Reading, Writing)
is actually a MathScore and is not equal to the other scores ?
*/

select count(StudentID) as StudentID
from(
select s.StudentID as StudentID ,s.mathScore as mathScore,s.writingScore as writingScore,
		s.readingScore as readingScore
from student s
where s.mathScore > s.readingScore AND s.mathScore > s.writingScore
)a
where StudentID between 40 and 50


/*
Calculate the 'Success Ratio' for Group E in the first 100 rows (IDs 1-100).
The success ratio is defined as: (number of students from Group E who completed a course)
divided by (total number of students from Group E). Express the result as a simple fraction or percentage.
*/

select CONVERT(float,com)/CONVERT(float,countstundetE) as SuccessRatio
from(
select sum(case
			when s.testPreparationCourse='completed' then 1 end)as com
			,count(*) as countstundetE
from student s
where s.raceEthnicityGroup='E' and StudentID between 1 and 100 )a
