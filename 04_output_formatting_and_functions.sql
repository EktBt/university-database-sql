USE SharedDatabase;

/* 4. Составьте запрос для таблицы STUDENT таким образом, чтобы выходная 
таблица содержала всего один столбец в следующем виде: 
Борис Кузнецов родился в 1981 году. */
SELECT NAME + ' ' + SURNAME + ' родился в ' + CAST(YEAR(BIRTHDAY) AS VARCHAR) + ' году.' AS StudentInfo
FROM STUDENT
WHERE BIRTHDAY IS NOT NULL;

/* 5. Вывести фамилии, имена студентов и величину получаемых ими 
стипендий, при этом значения стипендий должны быть увеличены в 100 раз. */
SELECT SURNAME AS Фамилия, NAME AS Имя, STIPEND * 100 AS Стипендия
FROM STUDENT;

/* 6. То же, что и в задаче 4, но только для студентов 1, 2 и 4-го курсов и таким 
образом, чтобы фамилии и имена были выведены прописными буквами. */
SELECT UPPER(NAME) + ' ' + UPPER(SURNAME) + ' родился в ' + CAST(YEAR(BIRTHDAY) AS VARCHAR) + ' году.' AS StudentInfo
FROM STUDENT
WHERE BIRTHDAY IS NOT NULL AND KURS IN (1, 2, 4);

/* 7. Составьте запрос для таблицы UNIVERSITY таким образом, чтобы выходная 
таблица содержала всего один столбец в следующем виде: 
Код-10; ВГУ-г.ВОРОНЕЖ; Рейтинг=296. */
SELECT 'Код-' + CAST(UNIV_ID AS VARCHAR) + '; ' + UNIV_NAME + '-г.' + UPPER(CITY) + '; Рейтинг=' + CAST(RATING AS VARCHAR) + '.' AS UniversityInfo
FROM UNIVERSITY;

/* 8. То же, что и в задаче 7, но значения рейтинга требуется округлить до 
первого знака (например, значение 382 округляется до 400). */
SELECT 'Код-' + CAST(UNIV_ID AS VARCHAR) + '; ' + UNIV_NAME + '-г.' + UPPER(CITY) + '; Рейтинг=' + CAST(ROUND(RATING, -2) AS VARCHAR) + '.' AS UniversityInfo
FROM UNIVERSITY;
