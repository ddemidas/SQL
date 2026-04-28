-- 1
-- What are the column names?
select td.*
from transaction_data td
where 1=1
limit 10;

-- 2
-- Find the full_names and emails
-- of the transactions listing 20252 as the zip code.
select td.full_name, td.email
from transaction_data td
where 1=1
and td.zip IN
(
  '20252'
);

-- 3
-- Use a query to find the names 
-- and emails associated with these transactions.
--select td.full_name, td.email
select td.ip_address, td.email
from transaction_data td
where 1=1
and td.full_name = 'Art Vandelay'
or td.full_name like '% der %'
--and td.ip_address NOT LIKE '10.%'
;

-- 4
-- Find the ip_addresses and emails listed with these transactions.
select td.ip_address, td.email
from transaction_data td
where 1=1
--and td.full_name = 'Art Vandelay'
--or td.full_name like '% der %'
--and td.ip_address NOT LIKE '10.%'
and td.ip_address LIKE '10.%'
;

-- 5
-- Find the emails in transaction_data with
-- ‘temp_email.com’ as a domain.
select td.email
from transaction_data td
where 1=1
--and td.full_name = 'Art Vandelay'
--or td.full_name like '% der %'
--and td.ip_address NOT LIKE '10.%'
--and td.ip_address LIKE '10.%'
and td.email like '%@temp_email.com%'
;

-- 6
-- The finance department is looking for a specific transaction. 
-- They know that the transaction occurred from an ip address starting 
-- with ‘120.’ and their full name starts with ‘John’.

-- Can you find the transaction?
select td.*
from transaction_data td
where 1=1
and td.ip_address like '120.%'
and td.full_name like 'John%';
-- 7
-- Challenge
-- Return only those customers residing in GA. Use the list of ZIP CODE prefixes
-- (https://en.wikipedia.org/wiki/List_of_ZIP_Code_prefixes)
-- to determine the best query for zip codes belonging to Georgia(GA).
/*
select zip
from transaction_data
where zip like '3%';
*/

/*
select zip, 
case
	--when zip (between 30000 and 30099) then 'GA'
  --when zip >= 30000 then 'GA'
  when zip like '3%' then 'GA'
	else 'NOT_GA'
end as zip_meaning
from transaction_data;
*/

/*
select zip,
case
	when zip like '300%' then 'GA_Atlanta_East'
	when zip like '301%' then 'GA_Atlanta_Northwest'
	when zip like '302%' then 'GA_Atlanta_South'
	when zip like '303%' then 'GA_Atlanta_Main'
	when zip like '304%' then 'GA_Swainsboro'
	when zip like '305%' then 'GA_Gainesville'
	when zip like '306%' then 'GA_Athens'
	when zip like '307%' then 'GA_Chattanooga'
	when zip like '308%' then 'GA_Augusta_Vicinity'
	when zip like '309%' then 'GA_Augusta_Main'
	when zip like '310%' then 'GA_Macon_Vicinity'
	when zip like '311%' then 'GA_Atlanta_PO_Boxes'
	when zip like '312%' then 'GA_Macon_Main'
	when zip like '313%' then 'GA_Savannah_Vicinity'
	when zip like '314%' then 'GA_Savannah_Main'
	when zip like '315%' then 'GA_Waycross'
	when zip like '316%' then 'GA_Valdosta'
	when zip like '317%' then 'GA_Albany'
	when zip like '318%' then 'GA_Columbus_Vicinity'
	when zip like '319%' then 'GA_Columbus_Main'
	else 'NOT_GA'
end as zip_meaning
from transaction_data;
*/

--/*
select zip, *
from transaction_data
where 1=1
and zip IN

(select zip from
	(
	select zip,
	case
		when zip like '300%' then 'GA_Atlanta_East'
		when zip like '301%' then 'GA_Atlanta_Northwest'
		when zip like '302%' then 'GA_Atlanta_South'
		when zip like '303%' then 'GA_Atlanta_Main'
		when zip like '304%' then 'GA_Swainsboro'
		when zip like '305%' then 'GA_Gainesville'
		when zip like '306%' then 'GA_Athens'
		when zip like '307%' then 'GA_Chattanooga'
		when zip like '308%' then 'GA_Augusta_Vicinity'
		when zip like '309%' then 'GA_Augusta_Main'
		when zip like '310%' then 'GA_Macon_Vicinity'
		when zip like '311%' then 'GA_Atlanta_PO_Boxes'
		when zip like '312%' then 'GA_Macon_Main'
		when zip like '313%' then 'GA_Savannah_Vicinity'
		when zip like '314%' then 'GA_Savannah_Main'
		when zip like '315%' then 'GA_Waycross'
		when zip like '316%' then 'GA_Valdosta'
		when zip like '317%' then 'GA_Albany'
		when zip like '318%' then 'GA_Columbus_Vicinity'
		when zip like '319%' then 'GA_Columbus_Main'
		else 'NOT_GA'
	end as zip_meaning
	from transaction_data
	)
)
and zip between 30000 and 31999
;
--*/