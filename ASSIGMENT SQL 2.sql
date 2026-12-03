CREATE DATABASE JOINS;
USE JOINS;
CREATE TABLE MOVIES (
MOVIE_ID INT PRIMARY KEY,
TITLE varchar(255),
BUDGET decimal(15,2) );
CREATE TABLE RATINGS (
USER_ID INT,
MOVIE_ID INT,
RATING DECIMAL(3,1) ,
PRIMARY KEY (USER_ID, MOVIE_ID),
foreign key (MOVIE_ID) references MOVIES(MOVIE_ID)
);
CREATE TABLE CREDITS (CREDIT_ID INT primary KEY,
MOVIE_ID INT,
PERSON_NAME VARCHAR(255),
ROLE_TYPE VARCHAR(100),
CHARACTER_NAME VARCHAR(255),
DEPARTMENT VARCHAR(100),
GENDER VARCHAR(50),
NATIONALITY VARCHAR(100),
SALARY DECIMAL(15,2),
CREDIT_ORDER INT,
foreign key (MOVIE_ID) references MOVIES(MOVIE_ID)
);
select movie_id
from ratings;
select movies . title,
ratings . rating 
from movies
inner join ratings
on movies . movie_id = ratings . movie_id; 

select distinct movies . title,
movies . budget 
from movies
inner join ratings
on movies . movie_id = ratings . movie_id;

select distinct movies . movie_id,
movies . title 
from movies 
inner join credits
on movies . movie_id = credits . movie_id;


select movies.title,
ratings.rating
from movies
left join ratings
on movies.movie_id = ratings.movie_id;

select movies.movie_id,
movies.title
from movies
left join ratings
on movies.movie_id = ratings.movie_id
where ratings.movie_id is null


select movies.title,
AVG(RATINGS.RATING) AS AVERAGE_RATING
FROM MOVIES
LEFT JOIN RATINGS
ON MOVIES.MOVIE_ID = RATINGS.MOVIE_ID 
GROUP BY MOVIES.MOVIE_ID, MOVIES.TITLE


SELECT 
MOVIES.MOVIE_ID AS MOVIES_ID,
RATINGS.MOVIE_ID AS RATINGS_ID
FROM MOVIES
LEFT JOIN RATINGS
ON MOVIES.MOVIE_ID = RATINGS.MOVIE_ID
UNION
SELECT
MOVIES.MOVIE_ID AS MOVIES_ID,
RATINGS.MOVIE_ID AS RATING_ID
FROM MOVIES
RIGHT JOIN RATINGS
ON MOVIES.MOVIE_ID = RATINGS.MOVIE_ID;

SELECT movies.movie_id, 'Movies only' AS source
FROM movies
LEFT JOIN ratings
ON movies.movie_id = ratings.movie_id
WHERE ratings.movie_id IS NULL

UNION

SELECT ratings.movie_id, 'Ratings only' AS source
FROM ratings
LEFT JOIN movies
ON ratings.movie_id = movies.movie_id
WHERE movies.movie_id IS NULL;


SELECT MOVIE_ID
FROM MOVIES
UNION
SELECT MOVIE_ID
FROM RATINGS;

SELECT MOVIE_ID
FROM MOVIES 
UNION ALL
SELECT MOVIE_ID
FROM RATINGS;

SELECT TITLE AS RESULT 
FROM MOVIES 
UNION ALL 
SELECT CAST(USER_ID AS CHAR)AS RESULT
FROM RATINGS; 

SELECT
    movies.title,
    COUNT(DISTINCT ratings.user_id) AS total_users
FROM movies
INNER JOIN ratings
ON movies.movie_id = ratings.movie_id
GROUP BY movies.movie_id, movies.title
HAVING COUNT(DISTINCT ratings.user_id) > 10;

	
    
  SELECT
    movies.title,
    AVG(ratings.rating) AS average_rating
FROM movies
INNER JOIN ratings
ON movies.movie_id = ratings.movie_id
GROUP BY movies.movie_id, movies.title
HAVING AVG(ratings.rating) > (
    SELECT AVG(rating)
    FROM ratings
);  



SELECT DISTINCT
    movies.movie_id,
    movies.title
FROM movies
INNER JOIN credits
ON movies.movie_id = credits.movie_id
LEFT JOIN ratings
ON movies.movie_id = ratings.movie_id
WHERE ratings.movie_id IS NULL;