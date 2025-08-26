# PROCESS I ALWAYS FOLLOW TO CLEANING MY DATA
# 1. Remove Duplicates
# 2. standardize the data
# 3. Remove Null and blank values 
# 4. Remove columns and rows that are not necessary

# WE WILL USE CTES TO REMOVE THE DUPLICATES, BUT FIRST YOU HAVE TO CREATE A DUPLICATE TABLE
select * 
from layoffs;

CREATE TABLE layoff_duplicate
like layoffs;

select *
from layoff_duplicate;

insert layoff_duplicate
select *
from layoffs;

select *
from layoff_duplicate;

select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoff_duplicate;

with duplicate_cte as 
(
	select *,
	row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
    from layoff_duplicate
)
select *
from duplicate_cte
where row_num > 1;

select * 
from layoff_duplicate 
where company = 'Yahoo';
# NOW THAT THE CTE WORKS WE WILL CREATE ANOTHER TABLE USING IT AND DELETE THE DUPLICATES IN ONE GO

with duplicate_cte as 
(
	select *,
	row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
    from layoff_duplicate
)
select *
from duplicate_cte
where row_num > 1;


CREATE TABLE `layoff_duplicate2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoff_duplicate2;

insert into layoff_duplicate2
select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoff_duplicate;

select *
from layoff_duplicate2
where row_num > 1;

delete
from layoff_duplicate2
where row_num > 1;

select *
from layoff_duplicate2
;

# NOW TO STANDARDIZING DATA- FINDIND AND FIXING THE ISSUES IN THE CSV FILE
SELECT DISTINCT (company)
from layoff_duplicate2;

select*
from layoff_duplicate2;

select company, trim((company))
from layoff_duplicate2;

update layoff_duplicate2
set company = trim(company);

select * 
from layoff_duplicate2;


select DISTINCT industry
from layoff_duplicate2
order by 1;

# SINCE WE HAVE CRYPTO AND CRYPTOCURRENCY AND THEY BOTH ARE THE SAME, WE FIX IT BY CHANGING IT ALL TO CRYPTO

SELECT *
from layoff_duplicate2
where industry like 'Crypto%';

update layoff_duplicate2
set industry = 'Crypto'
where industry like 'Crypto%';


SELECT *
from layoff_duplicate2
where industry like 'Crypto%';

select DISTINCT industry
from layoff_duplicate2;


select DISTINCT location
from layoff_duplicate2;

SELECT *
from layoff_duplicate2
order by 1;

select DISTINCT country
from layoff_duplicate2
order by 1;

# WE FOUND A TRAILING DOT IN ONE OF THE 'UNITED STATES', SO WE HAVE TO REMOVE ONE

SELECT DISTINCT country, trim(trailing '.' from country)
from layoff_duplicate2
ORDER BY 1;

update layoff_duplicate2
set country = trim(trailing '.' from country)
where country like 'United States%';

select DISTINCT country
from layoff_duplicate2
order by 1;
 
 
 # NOW WE HAVE TO CHANGE THE DATE FROM TEXT FORMAT TO DATE FORMAT
 SELECT `date`,
 STR_TO_DATE(`date`, '%m/%d/%Y')
 from layoff_duplicate2;

update layoff_duplicate2
set `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoff_duplicate2
modify COLUMN `date` DATE;

select *
from layoff_duplicate2;

# NOW TO GET RID OF NULL VALUES 

# TO FIND/GET THE NULL VALUES FROM YOUR TABLE;

SELECT *
from layoff_duplicate2
WHERE total_laid_off is Null and percentage_laid_off is NULL;

SELECT DISTINCT industry
from layoff_duplicate2;

SELECT *
from layoff_duplicate2
WHERE industry is Null or industry = '' ;

SELECT *
from layoff_duplicate2
WHERE company = 'airbnb' ;

# WE FOUND OUT THAT AIRBNB HAD A MISSING INDUSTRY AND ANOTHER AIRBNB HAD ITS INDUSTRY COLUMN FILLED SO WE CAN POPULATE IT
# WE WILL USE THE JOIN METHOD-SO WE WILL CHECT AND UPDATE THE SECOND SLOT 

select *
from layoff_duplicate2 t1
join layoff_duplicate2 t2
	on t1.company = t2.company
where(t1.industry is Null or t1.industry = '')
and t2.industry is NOT null;

# NOW WE UPDATE THE TABLE SINCE WE HAVE CONFIRMED THAT IT IS WORKING
# BUT WE HAVE TO SET THE BLANK SLOTS TO NULL SO IT WILL BE EASIER TO POPULATE IT

update layoff_duplicate2
set industry = NULL
where industry = '' ;

SELECT *
from layoff_duplicate2
WHERE industry is Null or industry = '' ;

# SINCE ALL THE BLANKS ARE NOW NULL WE WILL THEN RUN THE UPDATE STATEMENT 

update layoff_duplicate2 t1
join layoff_duplicate2 t2
	on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null and t2.industry is not NULL;

# TO CONFIRM IF IT GOT POPULATED

select *
from layoff_duplicate2
where company = 'airbnb';

# NOW I WILL BE DELETING THE NULL VALUES IN THE PERCENTAGE LAID OFF AND TOTAL LAID OFF, THEY WON'T HELP DURING THE EDA

delete
from layoff_duplicate2
where percentage_laid_off is null and total_laid_off is null;

# NOW TO VERIFY AND LOOK THROUGH THE TABLE
SELECT *
from layoff_duplicate2;

# NOW SINCE I HAVE HANDLED THE DUPLICATES, WE CAN REMOVE THE ROW_NUM COLUMN

ALTER TABLE layoff_duplicate2
drop COLUMN row_num;

# TO VERIFY THAT THE COLUMN WAS SUCCESSFULLY DROPPED

SELECT *
from layoff_duplicate2;

