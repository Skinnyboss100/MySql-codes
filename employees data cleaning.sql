select * from `test 2`;

select distinct gender
from `test 2`;

select distinct education
from `test 2`;

select * from `test 2`;

# TO WORK ON THIS DATA I MUST CREATE A DUPLICATE SO I DON'T MESS UP THE ORIGINAL TABLE
create table test2_staging
like  `test 2`;

select * 
from test2_staging;

insert test2_staging
select *
from `test 2`;

# TO SEE IF THE TABLE WAS COPIED 
select * 
from test2_staging;

select distinct education 
from test2_staging;

select *
from test2_staging
where education is Null
or education='';

update test2_staging
set education = 'N/A'
where education = '';

select * 
from test2_staging
where education = 'N/A';

select *
from test2_staging
where employee_id is Null
or employee_id ='';

select *
from test2_staging
where department is Null
or department ='';

select *
from test2_staging
where region is Null
or region ='';

select *
from test2_staging
where recruitment_channel is Null
or recruitment_channel ='';

select *
from test2_staging
where no_of_trainings is Null
or no_of_trainings ='';

select *
from test2_staging
where previous_year_rating is Null
or previous_year_rating ='N/A';

update test2_staging
set previous_year_rating = 0
where previous_year_rating = 'N/A';

select *
from test2_staging
where previous_year_rating is Null
or previous_year_rating = 0;

select *
from test2_staging
where length_of_service is Null
or length_of_service  = '';

select *
from test2_staging
where 'KPIs_met >80%'  = '';

select *
from test2_staging
where 'awards_won?' is Null
or 'awards_won?'  = '';

select *
from test2_staging
where avg_training_score is Null
or  avg_training_score = '';

# NOW THAT WE HAVE CHECKED FOR THE NULL AND BLANK VALUES AND FXED THEM
#WE REMOVE COLUMNS WE DON'T NEED

select *
from test2_staging;

Alter TABLE test2_staging
drop column region;

select *
from test2_staging;

Alter TABLE test2_staging
drop column `awards_won?`;

select *
from test2_staging;

select DISTINCT age
from test2_staging;

select * FROM test2_staging
where length_of_service ='34';

select *
from test2_staging;