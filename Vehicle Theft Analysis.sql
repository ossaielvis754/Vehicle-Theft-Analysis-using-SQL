use project;
select * from cartheft;
select distinct(vehicle_type)
from cartheft;

update cartheft
set vehicle_type = trim(vehicle_type);

update cartheft
set population = replace(population, ',', ''); 

update cartheft 
set population = replace(population, ' ', ''); 

update cartheft
set vehicle_type =
case
when vehicle_type =
'Station%%wagon' then 'Stationwagon'
when vehicle_type =
'Stati88onwagon' then 'Stationwagon'
when vehicle_type =
' ' then '-'
else vehicle_type
end;

select distinct (region)
from cartheft;

update cartheft
set region =
case 
when region =
'}{}Northland' then 'Northland'
when region =
'N??orthland' then 'Northland'
when region =
'Manawat?-Whanganui' then 'Manawat-Whanganui'
when region =
'Otago_+_)' then 'Otago'
else region 
end;

alter table cartheft
add column date_stolen_new date;

update cartheft
set date_stolen_new =
str_to_date(date_stolen, '%m/%d/%y');

alter table cartheft
drop column date_stolen;

#Find all vehicles stolen after 2020
select vehicle_desc, date_stolen_new as date_stolen
from cartheft
where year(date_stolen_new ) > 2020;

SELECT * from cartheft;

#Retrieve vehicles stolen in regions with a population greater than 1,000,000.
select vehicle_id,vehicle_desc, region, population
from cartheft
where population > 1000000;

#List vehicles that are either Black or White in color.
select vehicle_type, vehicle_desc, color
from cartheft
where color = 'Black' or color = 'White';

#Find vehicles where the model year is between 2015 and 2022.
select vehicle_id, vehicle_desc, model_year
from cartheft 
where model_year between 2015 and 2022;

#Classify vehicles into: (Permanently) “Old” (before 2010) “Moderate” (2010–2018) “New” (after 2018)
 alter table cartheft
 add column car_age varchar(25);
 
 update cartheft
 set car_age =
 case 
 when model_year < 2010 then 'Old'
 when model_year between 2010 and 2018 then 'Moderate'
 when model_year > 2018 then 'New'
 else model_year
 end;

#Categorize regions based on population density:  (Permanently) Low (<100), Medium (100–500), High (>500)
alter table cartheft
add column density_group varchar(25);

update cartheft
set density_group =
case
when density < 100 then 'Low'
when density between 100 and 500 then 'Medium'
when density > 500 then 'High'
else density
end;

#Create a column showing: “Recent Theft” if stolen in last 2 years, “Old Theft” otherwise
alter table cartheft
add column `theft timeframe` varchar(25);

update cartheft 
set `theft timeframe` =
case
when year(date_stolen_new) between 2026 and 2024 then 'Recent theft'
else 'Old theft'
end;

#Find the total number of vehicles stolen per region.
select region, count(vehicle_id) as Stolen_vehicles_no
from cartheft
group by region
order by Stolen_vehicles_no desc;

#Determine the most stolen vehicle type.
select vehicle_type, count(vehicle_id) as Stolen_vehicles_no
from cartheft
group by vehicle_type
order by Stolen_vehicles_no desc
limit 1;


#Rank regions based on number of stolen vehicles. theres a problem here
select region, count(vehicle_id) as stolen_vehicles, 
rank() over (order by count(vehicle_id) desc) as rnk
from cartheft
group by region
order by stolen_vehicles desc;

#Assign row numbers to vehicles stolen within each region.
select region, vehicle_id,
row_number() over (partition by region order by vehicle_id)
from cartheft;

#Find the top 3 most stolen vehicle makes in each region.
select region, count(make_name) as make_name, 
dense_rank() over (order by count(make_name) desc) as rnk
from cartheft
group by region
limit 3;

select *
from cartheft
where vehicle_type = "Unknown";

update cartheft
set vehicle_type = case when vehicle_type="" then "Unknown"
else vehicle_type
end; 

select distinct (vehicle_type)
from cartheft;
select * from cartheft;

#Calculate total of stolen vehicles by date
select date_stolen_new, count(vehicle_id) as stolen_vehicles
from cartheft
group by date_stolen_new
order by stolen_vehicles desc;

#Show each vehicle along with the average theft count in its region
select region, vehicle_desc, count(vehicle_id) as theft_count,
avg(count(vehicle_id)) over (partition by region) as n
from cartheft
group by region, vehicle_desc;

#find regions with theft counts above the average.
#with theftByRegion as (
select region, count(vehicle_id) as theft_count,
avg(count(vehicle_id)) over (partition by region) as ATC
from cartheft
group by region
;




#Calculate total thefts per vehicle type, then filter types with more than 100 thefts
with Vehicle_stolen as (
select Vehicle_type, count(vehicle_id) as Theft_count
from cartheft
group by vehicle_type)
select * 
from vehicle_stolen 
where theft_count > 100;

#Find the top region and the most stolen vehicle type within that region
with Top_region as (
select region, vehicle_type, count(vehicle_id) as theft_count
from cartheft
group by region, vehicle_type)
select region, vehicle_type
from top_region
order by theft_count desc
limit 1;

