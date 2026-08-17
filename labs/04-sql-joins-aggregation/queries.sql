-- Module 04 Lab: Joins and Aggregation Against the Enterprise Schema
-- NOTE: Nadia Farouk (client 11) is already in the schema with no accounts.

-- 1. INNER JOIN: list every client's name alongside their advisor's name.
select c.name cli_name,a.name as adv_name from clients c inner join advisors a on c.advisor_id=a.advisor_id;

-- 2a. LEFT JOIN: list every client's name alongside any account they have.
-- Confirm Nadia Farouk appears with NULL account columns.
select c.name cli_name, a.account_type, a.account_id from clients c left join accounts a on a.client_id = c.client_id;

-- 2b. Rewrite 2a as an INNER JOIN and confirm Nadia Farouk disappears. Why?
select c.name cli_name, a.account_type, a.account_id from clients c inner join accounts a on a.client_id = c.client_id;

-- 3. Three-table join: account ID and type, client name, advisor name.
select a.account_id,a.account_type,c.name cli_name,adv.name adv_name from accounts a inner join clients c on c.client_id = a.client_id join advisors adv on adv.advisor_id = c.advisor_id;

-- 4. GROUP BY: for each advisor, count how many clients they manage.
select count(*),advisor_id from clients group by advisor_id;

-- 5. HAVING: advisors managing three or more clients.
select advisor_id,count(*) from clients group by advisor_id having count(client_id)>=3;


-- 6. Total value of all BUY transactions per account, highest first.
select sum(quantity*price),account_id from transactions where txn_type = 'BUY' group by account_id ;

-- 7. Window function: client name and join date, with RANK() by join date.
SELECT name, joined_date,
       RANK() OVER (ORDER BY joined_date) AS join_order
FROM clients;
