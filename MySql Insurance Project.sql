
# (1) Total Policy (KPIs)
Select count(policy_id)as total_policy from policy ;

# (2) Total Claim Amount (KPIs)
select sum(claim_amount)as total_amount from claims;

# (3)Total Customers (KPIs)
select count(distinct customer_id) as total_customers from policy ;

# (4) Policy Expiring this year (KPIs)
select count(*) as expring_policies from policy where year(`policy end date`) = year(curdate());

# (5) age bucket wise policy count (Chart)
select 
CASE 
when c.age between 18 and 25 then '18-25'
when c.age between 26 and 35 then '26-35'
when c.age between 36 and 45 then '36-45'
when c.age between 46 and 60 then '46-60'
else '60+' 
end as age_bucket , 
count(p.policy_id) as policy_count
from customer c 
join policy p 
on c.customer_id = p.customer_id 
group by age_bucket 
order by age_bucket ;

 # (6) Gender Wise Policy Count 
select c.gender ,
count(distinct p.policy_id) as policy_count from customer c 
join policy p on c.customer_id = p.customer_id where c.gender is not null group by c.gender ;

# (7) Policy Type Wise POlicy Count 
select policy_type , count(*) as policy_count from policy group by policy_type ;

# (8) Payment Status Wise Policy Count 
Select payment_status , count(*) as policy_count from payment group by payment_status;


# (9) Permium Growth Trend (KPIs)
select year(`policy start Date`) as years , round(sum(Premium_amount),2) as 
Total_Primum from policy group by  year(`policy start Date`) order by years ;

# (10) Claim Status Wise Policy Count 
select claim_Status , count(*) as policy_count from claims group by claim_status ;



