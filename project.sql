SELECT * FROM sys.c_layoffs;

with dup_cte as
(
select *,
ROW_NUMBER() over (partition by company, location, industry,
 total_laid_off, percentage_laid_off, date, stage, country, funds_raised_millions) as row_num
 from c_layoffs
)
select *
from dup_cte
where row_num > 1;


SELECT * FROM sys.c_layoffs
where company = 'Yahoo';


CREATE TABLE `c_layoffs2`(
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


insert into c_layoffs2
select *,
ROW_NUMBER() over (partition by company, location, industry,
 total_laid_off, percentage_laid_off, date, stage, country, funds_raised_millions) as row_num
 from c_layoffs
;



select *
from c_layoffs2;


delete 
from c_layoffs2
where row_num > 1;



select *
from c_layoffs2
;

select company, trim(company)
from c_layoffs2
;


update company
set company =trim(company);


SELECT DISTINCT date
FROM c_layoffs2
WHERE date LIKE ' %' OR date LIKE '% ';



select *
from c_layoffs2
where company = 'Ada'
;

select company, 'company%'
from c_layoffs2;


SELECT a.company AS word1, b.company AS word2
FROM sys.c_layoffs2 a
JOIN sys.c_layoffs2 b
  ON SOUNDEX(a.company) = SOUNDEX(b.company)
  AND a.company <> b.company
ORDER BY word1, word2;






SELECT a.company AS word1, b.company AS word2,
       levenshtein(a.company, b.company) AS distance
FROM (SELECT * FROM sys.c_layoffs2 LIMIT 500) a
JOIN (SELECT * FROM sys.c_layoffs2 LIMIT 500) b
  ON a.company <> b.company
  AND LEFT(a.company, 2) = LEFT(b.company, 2)
WHERE levenshtein(a.company, b.company) <= 2
ORDER BY distance, word1, word2;


select distinct company, location
from c_layoffs2
order by 1;


SELECT 
    a.company AS word1,
    b.company AS word2,
    a.location,
    a.industry,
    levenshtein(a.company, b.company) AS distance
FROM sys.c_layoffs2 a
JOIN sys.c_layoffs2 b
    ON a.company < b.company
    AND a.location = b.location
    AND a.industry = b.industry
    AND LEFT(a.company, 3) = LEFT(b.company, 3)
    AND a.company NOT LIKE '%copy%'
    AND b.company NOT LIKE '%copy%'
WHERE levenshtein(a.company, b.company) <= 2
ORDER BY a.location, distance, word1, word2;


SELECT DISTINCT
    a.company AS word1,
    b.company AS word2,
    a.location,
    a.industry,
    levenshtein(a.company, b.company) AS distance
FROM sys.c_layoffs2 a
JOIN sys.c_layoffs2 b
    ON a.company < b.company
    AND a.location = b.location
    AND a.industry = b.industry
    AND LEFT(a.company, 3) = LEFT(b.company, 3)
    AND a.company NOT LIKE '%copy%'
    AND b.company NOT LIKE '%copy%'
WHERE levenshtein(a.company, b.company) <= 2
ORDER BY a.location, distance, word1, word2;


select *
from c_layoffs2;


select distinctrow *
from c_layoffs2
where company = 'Olive'
or company = 'Lido'
 or company = 'Stash'
 or company = 'Ada' 
or company like  'Olive%'
or company like 'Lido%'
 or company like 'Stash%'
 or company like 'Ada%';

update c_layoffs2
set company = 'Lido Learning' where  company = 'Lido';



SELECT DISTINCT
    a.country AS word1,
    b.country AS word2,
    a.industry,
    a.company,
    levenshtein(a.country, b.country) AS distance
FROM sys.c_layoffs2 a
JOIN sys.c_layoffs2 b
    ON a.country < b.country
    AND a.industry = b.industry
    AND a.company = b.company
    AND LEFT(a.country, 3) = LEFT(b.country, 3)
    AND a.country NOT LIKE '%copy%'
    AND b.country NOT LIKE '%copy%'
WHERE levenshtein(a.country, b.country) <= 2
ORDER BY a.industry, distance, word1, word2;


select *
from c_layoffs2
where industry = 'Crypto'
or industry like 'Crypto%';


update c_layoffs2
set industry = 'Crypto' where  industry like 'Crypto%';

select 
trim(trailing '.' from country) t_country
from c_layoffs2;

update c_layoffs2
set country = trim(trailing '.' from country) ;


  select DATE,
     STR_TO_DATE(`date`, '%m/%d/%Y') AS DATE_Y
  from c_layoffs2;

UPDATE c_layoffs2
SET DATE = STR_TO_DATE(`date`, '%m/%d/%Y');

SELECT *
FROM c_layoffs2
WHERE (company IS NULL OR TRIM(company) = '')
   OR (location IS NULL OR TRIM(location) = '')
   OR (stage IS NULL OR TRIM(stage) = '')
   OR (country IS NULL OR TRIM(country) = '')
   OR (`date` IS NULL OR TRIM(`date`) = '')
   OR (funds_raised_millions IS NULL OR TRIM(CAST(funds_raised_millions AS CHAR)) = '')
   OR (percentage_laid_off IS NULL OR TRIM(CAST(percentage_laid_off AS CHAR)) = '')
   OR (total_laid_off IS NULL OR TRIM(CAST(total_laid_off AS CHAR)) = '')
   OR (industry IS NULL OR TRIM(industry) = '');
   

SELECT *
FROM c_layoffs2
WHERE (funds_raised_millions IS NULL OR ' ');

SELECT *
FROM c_layoffs2
WHERE company = 'Bally''s Interactive';

alter table c_layoffs2
modify column `date` date;



