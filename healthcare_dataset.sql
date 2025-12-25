select * from healthcare;

--Find the total treatment cost per medical condition.
select medical_condition,
ROUND(SUM(billing_amount::numeric),2) as total_treatment_cost
from healthcare
group by medical_condition
order by total_treatment_cost Desc;


--Count the number of patients per insurance provider.
SELECT insurance_provider,
count(name) as no_of_patients
from healthcare
group by insurance_provider
order by no_of_patients Desc;


--Calculate the average treatment cost per medical condition.
select medical_condition,
ROUND(AVG(billing_amount::numeric),2) as avg_treatment_cost
from healthcare
group by medical_condition
order by avg_treatment_cost Desc;

--List all patients whose treatment cost is above 25,000.
select name, 
billing_amount  AS treatment_cost
from healthcare
where billing_amount > 25000;

--Find the top 5 patients who spent the most.
select name AS no_of_patients,
ROUND(SUM(billing_amount::numeric),2) as treatment_cost
from healthcare
group by no_of_patients
order by treatment_cost DESC
limit 5;

--Count the number of patients per medical condition per insurance provider.
select count(name) as no_of_patients,
medical_condition,
insurance_Provider
from healthcare
group by medical_condition,insurance_provider
order by no_of_patients;

--Find the most expensive treatment per insurance provider.
select insurance_provider,
MAX(billing_amount) as most_expensive_treatment
from healthcare
group by insurance_provider
order by most_expensive_treatment DESC;

--List patients with either Diabetes or Hypertension.
select name as no_of_patients,
medical_condition
from healthcare
where medical_condition IN ('Diabetes','Hypertension');

--Calculate the total revenue per insurance provider.
select insurance_provider,
SUM(billing_amount) as total_revenue
from healthcare
group by insurance_provider
order by total_revenue DESC;

--Find patients whose treatment cost is above the average treatment cost.
select name,
billing_amount
from healthcare
where billing_amount >( select AVG(billing_amount) as avg_treatment_cost from healthcare);

--Which medical conditions generate the most revenue?
select medical_condition,
ROUND(SUM(billing_amount::numeric), 2) as total_revenue
from healthcare
group by medical_condition
order by total_revenue DESC;

--Calculate what percentage each medical condition contributes to the total billing amount.
select medical_condition,
SUM(billing_amount) as total_revenue,
ROUND((SUM(billing_amount::numeric)*100.0 / (select SUM(billing_amount::numeric) from healthcare)),2) as revenue_percentage
from healthcare
group by medical_condition
order by revenue_percentage DESC;

--Find Distribution of patients per medical condition by percentage.
SELECT medical_condition,
       COUNT(*) AS total_patients,
       ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare)),2) AS percentage
FROM healthcare
GROUP BY medical_condition
ORDER BY total_patients DESC;
