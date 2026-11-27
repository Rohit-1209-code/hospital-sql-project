create database if not exists hospital_project;
use hospital_project ; 
/*
Level 1: SELECT, WHERE, ORDER BY, LIMIT, DISTINCT
1. Show all the patients.*/
select * from patients ; 
/*
2. Show only doctor_name and consultation_fee, sorted by fee from highest to lowest.*/
select doctor_name , consultation_fee from doctors
order by consultation_fee desc ;
/*
3. Show the female patients.*/
select * from patients
where upper(gender) = 'FEMALE';
/*
4. Show the patients who are older than 50.*/
select * from patients
where age > 50  ;
/*
5. Show the patients who live in Delhi or Chandigarh.*/
select * from patients
where upper(city) in ('DELHI' , 'CHANDIGARH')    ; 
/*
6. Show the doctors with more than 10 years of experience.*/
select * from doctors 
where experience_years > 10 ; 
/*
7. Show the visits where visit_type is 'Emergency'.*/
select * from visits 
where upper(visit_type) = 'EMERGENCY'; 
/*
8. Show the medicines whose name starts with 'P'.*/
select * from medicines
where medicine_name like 'P%'  ;
/*
9. Show the visits made between 2026-03-01 and 2026-05-31 (use BETWEEN).*/
select * from visits
where visit_date between '2026-03-01' and '2026-05-31' ; 
/*
10. Show the unique cities of the patients (use DISTINCT).*/
select distinct city  from patients ; 
/*
11. Show the 5 most expensive medicines.*/
select * from medicines
order by price desc 
limit 5  ; 
/*
Level 2: Aggregate Functions, GROUP BY, HAVING
*/
/*
12. How many patients are registered?*/
select count(distinct patient_id) as registered_patients from patients ; 
/*
13. How many visits were Completed and how many were Cancelled?*/
SELECT status, COUNT(*) AS total_visits
FROM visits
GROUP BY status;
/*
14. What is the total revenue (SUM of total_amount) from billing?*/
select sum(total_amount) as total_revenue from billing ; 
/*
15. What is the average bill amount?*/
select avg(total_amount) as average_bill_amount from billing ; 
/*
16. What are the highest and the lowest bill amounts?*/

select max(total_amount) as maximum_amount , min(total_amount) as minimum_amount  from billing ; 

/*
17. Show the number of patients in each city.*/
select  city , count(patient_id) as total_patients from patients
group by city ; 



/*
18. Show the number of visits for each visit_type.*/
select visit_type  , count( visit_type) as counted_visit  from visits 
group by visit_type ; 

/*
19. Show the total amount collected for each payment_mode.*/
select  payment_mode , sum(total_amount)  as total_amount_paidby  from billing 
group by payment_mode ; 

/*
20. Show the number of visits for each diagnosis.*/
select diagnosis , count(visit_id)  as counted_Visit from visits
group by diagnosis  ; 


/*
21. Show the diagnoses that appear in 3 or more visits (use HAVING).*/
select diagnosis , count(visit_id)  as counted_Visit from visits
group by diagnosis 
having counted_Visit >= 3   ; 

/*
22. Show the patients (patient_id) who visited the hospital more than once.*/
select patient_id , count(visit_id) as counted_visits from visits
group by patient_id 
having counted_visits > 1  ; 
/*
23. Show the average age of patients for each gender*/
select gender , avg(age) as average_age from patients 
group by gender ; 


/*
Level 3: Simple JOIN
24. Show each doctor's name along with their department_name.*/
select doctor_name , department_name from doctors A 
join departments B on A.department_id = B.department_id ; 

/*
25. Show patient_name and doctor_name for every visit.*/
select patient_name , doctor_name , visit_id from patients  A 
join visits B on A.patient_id = B.patient_id join doctors C on B.doctor_id = C.doctor_id   ; 

/*
26. Show the number of doctors in each department.*/

select department_name , count(doctor_id) as counted_doctors from doctors A join departments B on A.department_id = B.department_id 
group by department_name ; 

/*
27. Show the number of visits handled by each doctor (show doctor_name).*/

select doctor_name , count(B.visit_id) as counted_visit
 from doctors A join visits B on A.doctor_id = B.doctor_id 
 group by doctor_name ; 

/*
28. Show the total consultation_charge earned by each doctor.*/

select C.doctor_name , sum(consultation_charge) as Sum_CF from billing A 
join visits B on A.visit_id = B.visit_id join doctors C on B.doctor_id = C.doctor_id
group by C.doctor_name; 

/*
29. Show the total revenue of each department.*/
select D.department_name , sum(total_amount) as Total_revenue from billing A join visits B on A.visit_id = B.visit_id 
join doctors C on B.doctor_id = C.doctor_id join departments D on C.department_id = D.department_id 
group by D.department_name
; 
/*
30. Show patient_name, visit_date and total_amount for every bill.*/
select A.patient_name , B.visit_date, C.total_amount as total_amount from patients A
 join visits B on A.patient_id = B.patient_id join billing C on B.visit_id = C.visit_id 
  ; 


/*
31. Show the total amount paid by each patient, from highest to lowest.*/

select A.patient_name , sum(total_amount) as total_amount from patients A
 join visits B on A.patient_id = B.patient_id join billing C on B.visit_id = C.visit_id 
 where Upper(C.payment_status) = 'PAID'
 group by  A.patient_name 
 order by total_amount desc
 ;

/*
32. Show the bills whose payment_status is 'Pending' along with patient_name.*/
select A.patient_name , C.payment_status from patients A join visits B on A.patient_id = B.patient_id join billing C on B.visit_id = C.visit_id
where upper(C.payment_status) = 'PENDING' ; 
/*
33. Show the medicine names prescribed in each visit (join prescriptions and medicines).*/


select medicine_name , quantity , visit_id from medicines A join prescriptions B on A.medicine_id = B.medicine_id ; 


/*
34. Show the total quantity prescribed for each medicine.*/

select medicine_name , sum(quantity) as sum_P from medicines A 
join prescriptions B on A.medicine_id = B.medicine_id 
group by medicine_name; 

/*
35. Show the number of visits for each city of the patients.*/

select A.city , count(visit_id) as C_V  from patients A
 join visits B on A.patient_id = B.patient_id
 group by A.city  ;

/*
Level 4: Slightly Harder
36. Show the patients who have never had a Cancelled visit (hint: NOT IN).*/
select * from patients
where patient_id not in (
    select patient_id from visits
    where upper(status) = 'CANCELLED'
);

/*
37. Show the patients who have no bill at all (hint: NOT IN).*/
select * from patients
where patient_id not in (
    select A.patient_id
    from visits A
    join billing B on A.visit_id = B.visit_id
);

/*
38. Which doctor has treated the most patients?*/
select doctor_name, count(distinct B.patient_id) as total_patient
from doctors A
join visits B on A.doctor_id = B.doctor_id
group by doctor_name
order by total_patient desc
limit 1;

/*
39. Which medicine was prescribed the most (by total quantity)?*/
select A.medicine_name, sum(quantity) as total_quantity
from medicines A
join prescriptions B on A.medicine_id = B.medicine_id
group by A.medicine_name
order by total_quantity desc
limit 1;

/*
40. Show the total revenue of each month (hint: MONTH(visit_date)).*/
select month(B.visit_date) as Month_vise , sum(C.total_amount) as total_rev
from patients A
join visits B on A.patient_id = B.patient_id
join billing C on B.visit_id = C.visit_id
group by month(B.visit_date);

/*
41. Show the departments that earned more than 15000 in total revenue (use HAVING).*/
select department_name , sum(total_amount) as total_revenue
from doctors A
join visits B on A.doctor_id = B.doctor_id
join billing C on B.visit_id = C.visit_id
join departments D on A.department_id = D.department_id
group by department_name
having total_revenue > 15000;

/*
42. Show the Emergency visits along with patient_name, doctor_name and department_name (JOIN of 4 tables).*/
select B.patient_name , C.doctor_name , D.department_name
from visits A
join patients B on A.patient_id = B.patient_id
join doctors C on A.doctor_id = C.doctor_id
join departments D on C.department_id = D.department_id
where upper(A.visit_type) = 'EMERGENCY';

/*
43. Show the total pending amount (SUM of total_amount where payment_status = 'Pending').*/
select sum(total_amount) as total_Pending_amount from billing
where upper(payment_status) = 'PENDING';

/*
44. Show the patients who were prescribed 'Atorvastatin'.*/
select patient_name , medicine_name
from patients A
join visits B on A.patient_id = B.patient_id
join prescriptions C on B.visit_id = C.visit_id
join medicines D on C.medicine_id = D.medicine_id
where medicine_name = 'Atorvastatin';

/*
45. Show the top 3 patients by total billing amount.*/
select patient_name , sum(total_amount) as total_pay
from patients A
join visits B on A.patient_id = B.patient_id
join billing C on B.visit_id = C.visit_id
group by patient_name
order by total_pay desc
limit 3;
