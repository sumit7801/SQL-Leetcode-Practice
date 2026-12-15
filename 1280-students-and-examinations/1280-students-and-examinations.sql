WITH studentwithsubject as (

    Select student_id, student_name, subject_name
    from Students s
    cross join Subjects sb
),

attendedExams as (

    select student_id, subject_name, count(*) as attended_exams
    from Examinations
    group by student_id,subject_name
)

select  sws.student_id, sws.student_name, sws.subject_name, ifnull(ae.attended_exams,0) as attended_exams
from studentwithsubject as sws
left join attendedExams ae
on sws.student_id = ae.student_id
and sws.subject_name = ae.subject_name
order by student_id, subject_name



