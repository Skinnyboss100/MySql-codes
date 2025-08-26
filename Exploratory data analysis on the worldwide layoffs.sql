# EDA(WORKING WITH TOTAL LAID OFF AND PERCENTAGE LAID OFF THE MOST )

select * 
from layoff_duplicate2;

select MAX(total_laid_off),  MAX(percentage_laid_off)
from layoff_duplicate2;

# I WAS INQUISITIVE ABOUT WHAT COMPANY LAID OFF THE MOST STAFF AT A GO FROM ABOVE, SO I CHECKED USING 

select * 
from layoff_duplicate2
where total_laid_off = 12000;

# TO KNOW THE COMPANIES THAT WENT UNDER

select *
from layoff_duplicate2
where percentage_laid_off = 1
order by total_laid_off desc;

# TO SEE THE AMOUNT OF PEOPLE THAT GOT LAID OFF BY EACH COMPANY

select company, SUM(total_laid_off)
from layoff_duplicate2
group by company
order by 2 DESC;

# I WANT TO SEE THE DATE RANGE OF THE LAYOFFS DATA WE HAVE 

select MIN(`date`), MAX(`date`)
from layoff_duplicate2;


# I WANT TO SEE THE INDUSTRY THAT LAID OFF THE MOST 

select industry, SUM(total_laid_off)
from layoff_duplicate2
group by industry
order by 2 DESC;


# TO SEE THE COUNTRY WITH THE MOST LAYOFFS/ COUNTRIES THAT WERE HIT THE MOST 

select country, SUM(total_laid_off)
from layoff_duplicate2
group by country
order by 2 DESC;

# TO CHECK THE YEAR THAT HAD THE MOST LAYOFFS

select year(`date`), SUM(total_laid_off)
from layoff_duplicate2
GROUP BY year(`date`)
ORDER BY 1 Desc;

# TO GET THE SUM/TOTAL LAYOFFS BASED ON THE MONTHs  - TO DO THIS WE WILL USE CTES(COMMON TABLE EXPRESSIONS)

select * 
from layoff_duplicate2;

select substring(`date`, 1,7) as `MONTH`, SUM(total_laid_off) as total 
from layoff_duplicate2
where substring(`date`, 1,7) is not null
GROUP BY  substring(`date`, 1,7)
order by 1 Asc;

# NOW TO GET THE ROLLING SUM OF THE ABOVE

with Rolling_total as
(
select substring(`date`, 1,7) as `MONTH`, SUM(total_laid_off) as total_off 
from layoff_duplicate2
where substring(`date`, 1,7) is not null
GROUP BY  substring(`date`, 1,7)
order by 1 Asc
)
select `MONTH`, SUM(total_off) over(ORDER BY `MONTH`) as rolling_total
from Rolling_total;

# TO SEE THE TOTAL LAYOFFS PER COMPANY

select *
from layoff_duplicate2;

# TO SEE THE COMPANIES WITH THE HIGEST TOTAL LAYOFFS

select company, SUM(total_laid_off)
from layoff_duplicate2
GROUP BY company
order by 2 DESC ;

# TO SEE THE YEARS WHERE LAYOFFS WERE VERY HIGH

select company, year(`date`), SUM(total_laid_off)
from layoff_duplicate2
GROUP BY company, year(`date`)
order by 3 desc;

# USING CTES TO RANK THE COMPANIES BASED ON LAYOFFS

with company_year(company,years,total_laid_off) as
(
	select company, year(`date`),SUM(total_laid_off)
    from layoff_duplicate2
    group by company, year(`date`)
),company_year_rank as
(select *, 
DENSE_RANK() over(PARTITION BY years ORDER BY total_laid_off DESC) as ranking
from company_year
where years is not null
)
select *
from company_year_rank
where ranking <=5;

