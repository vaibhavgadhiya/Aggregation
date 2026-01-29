--Question 1 : Count how many cities are there in each country?

select countrycode, count(Name) from city
group by countrycode;

--Question 2 : Display all continents having more than 30 countries.

select continent from country
group by continent 
having count(*) > 30;

--Question 3 : List regions whose total population exceeds 200 million.


select region, sum(population) from country
group by region having sum(population) > 200000000;

--Question 4 : Find the top 5 continents by average GNP per country.

select continent, avg(gnp) as AVGGNP from country 
group by continent 
order by AVGGNP desc
limit 5;

----Question 5 : Find the total number of official languages spoken in each continent.


select Continent as c, COUNT(distinct cl.Language) as TotalOfficialLanguages
from country c
join countrylanguage as cl on c.Code = cl.CountryCode
where cl.IsOfficial = 'T'
group by c.Continent;

Question 6 : Find the maximum and minimum GNP for each continent..

select continent, max(gnp) as MAX_GNP, min(gnp) as MIN_GNP from country
group by continent;


Question 7 : Find the country with the highest average city population.

select country.Name,
Avg(city.Population) AS AvgCityPopulation
from country
join city on country.Code = city.CountryCode
group by country.Name
order by AvgCityPopulation desc
limit 1;

Question 8 : List continents where the average city population is greater than 200,000.

select country.Continent,
avg(city.Population) AS AvgCityPopulation
from country
join city
on country.Code = city.CountryCode
group by country.Continent
having avg(city.Population) > 200000;

Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
expectancy descending.

select Continent,
       sum(Population) as TotalPopulation,
       avg(LifeExpectancy) as AvgLifeExpectancy
from country
group by Continent
order by AvgLifeExpectancy desc;

Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
the total population is over 200 million.

select Continent,
avg(LifeExpectancy) as AvgLifeExpectancy,
sum(Population) as TotalPopulation
from country
group by Continent
having sum(Population) > 200000000
order by AvgLifeExpectancy desc
limit 3;






