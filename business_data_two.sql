-- use big_data

-- select * from customer_visits
-- insert into customer_visits (
-- visit_id,
-- customer_id,
-- visit_date,
-- visit_type,
-- intrested_model,
-- budjet_range,
-- purchase_intent_level,
-- primary_objection,
-- confidence_level,
-- decision_time_estimate,
-- test_drive_taken,
-- exchange_required
-- ) values (
-- 110, 10, '2026-03-10', 'old data', 'new venue MT', '10-15L', 'medium', 'price',
-- 3, 'warm', 'appt taken', 'no'
-- ),(
-- 111, 11, '2026-03-10', 'old data', 'new creta MT', '15-20L', 'high', 'price',
-- 4, 'hot', 'appt taken', 'no'
-- ), (
-- 112, 12, '2026-03-10', 'old data', 'new creta MT', '10-15L', 'medium', 'price',
-- 3, 'warm', 'appt taken', 'no'
-- ), (
-- 113, 13, '2026-03-10', 'old data', 'new aura MT', '10-15L', 'medium', 'price',
-- 3, 'warm', 'appt taken', 'no'
-- )

-- desc follow_ups
-- select * from follow_ups

-- insert into follow_ups (
-- followup_id,
-- visit_id,
-- f_date,
-- f_status,
-- remarks
-- ) values (21, 110, '2026-03-10', 'intrested', 'asking td on coming thursday'
-- ), (
-- 22, 111, '2026-03-10', 'intrested', 'asking td on tomorrow / 11-03'
-- ), (
-- 23, 112, '2026-03-10', 'intretsed', 'asking td on  tomorrow / 11-03'
-- ), (
-- 24, 113, '2026-03-10', 'intrested', 'asking td on coming saturday'
-- )

-- select * from follow_ups
-- insert into follow_ups (
-- followup_id,
-- visit_id,
-- f_date,
-- f_status,
-- remarks
-- ) values (25, 104, '2026-03-10', 'intrested', 'agian came the stage of shown interest on venue'
-- )

-- insert into follow_ups (
-- followup_id,
-- visit_id,
-- f_date,
-- f_status,
-- remarks
-- ) values (26, 109, '2026-03-10', 'intrested', 'customer went to
--  madurai due to emergency and will back on line in few days'
-- )

-- select * from follow_ups

-- show tables
-- select * from customers
-- select * from follow_ups

-- select customers.customer_name,
-- customer_visits.intrested_model,
-- follow_ups.remarks 
-- from customers 
-- join customer_visits
-- on customers.customer_id = customer_visits.customer_id
-- join follow_ups
-- on customer_visits.visit_id = follow_ups.visit_id
-- where customer_visits.visit_id = 106
-- order by f_date desc
-- limit 2

-- select * from customers


-- select customers.customer_name,
-- customer_visits.intrested_model,
-- customer_visits.visit_id,
-- follow_ups.remarks
-- from customers
-- join customer_visits 
-- on customers.customer_id = customer_visits.customer_id
-- join follow_ups
-- on customer_visits.visit_id = follow_ups.visit_id
-- where customer_visits.visit_id
-- order by customers.customer_name, follow_ups.remarks

-- select * from customers
-- select * from customer_visits
-- select * from follow_ups

--  select customers.customer_name, f_status
--  from customers join
--  follow_ups 
--  where f_status = 'lost'

 -- select * from customers
 -- select * from follow_ups
 
 -- select count(*) from customers
 
 -- rename table customer_visits to visits
 -- show tables
 -- rename table exchange_details to exchanges
 -- rename table follow_ups to followups
 -- rename table sales_outcomes to results
 
 -- select * from results
 -- select * from visits
 -- select * from customers
 
--  insert into customers (
--  customer_id, customer_name, phone_no,age,
--  location, occupation, repeat_customer
--  ) values (
--  14, 'Mr.aravinth', '9789661135', 35, 'velacherry', 'SRM medical', false
--  ), (
--  15, 'Mr.jeyasurya', '9566212733', 33, 'meenampakkam', 'american xpress', false
--  ), (
--  16, 'Mr.jashwanth', '8946019066', 31, 'velacherry', 'IIT staff', true
--  ), (
--  17, 'Mr.vimal', '9842192108', 35, 'nagappatinam', 'self employeed', false
--  ), (
--  18, 'Mr.dhamodharan', '9094844100', 40, 'medavakkam', 'HCL of his wife ', false
--  )

-- select * from followups
-- set sql_safe_updates = 0
-- update followups set visit_id = 118 where followup_id = 41

-- select * from followups

-- select * from visits

-- select 
-- visits.intent,
-- count(distinct visits.visit_id) as total_visits,
-- count(distinct results.visit_id)as total_bookings,
-- (count(distinct results.visit_id) * 100.0 / count(distinct visits.visit_id)) as conversion_rate
-- from visits 
-- left join results
-- on visits.visit_id = results.visit_id
-- group by visits.intent

-- set sql_safe_updates = 0
-- update visits set drive = 'no' where visit_id = 102
-- update visits set drive = 'no' where visit_id between 110 and 113

-- select visit_id, count(visit_id) from followups
-- group by visit_id

-- select * from followups
-- set sql_safe_updates = 0
-- update followups set f_status = 'lost' 
-- where followup_id = 27





