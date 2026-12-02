USE SharedDatabase;

/* 27. Напишите запрос, выбирающий данные об именах всех студентов, 
имеющих по предмету с идентификатором 10 балл выше общего среднего балла. */
SELECT s.SURNAME, s.NAME
FROM STUDENT s
INNER JOIN EXAM_MARKS em ON s.STUDENT_ID = em.STUDENT_ID
WHERE em.SUBJ_ID = 10
  AND em.MARK > (
      SELECT AVG(MARK * 1.0)
      FROM EXAM_MARKS
      WHERE SUBJ_ID = 10
  );

/* 29. Напишите запрос, выполняющий вывод количества предметов, по 
которым экзаменовался каждый студент, сдававший более 1 предмета. */
SELECT 
    s.STUDENT_ID, 
    s.SURNAME, 
    s.NAME, 
    COUNT(DISTINCT em.SUBJ_ID) AS Колво_предметов
FROM STUDENT s
INNER JOIN EXAM_MARKS em ON s.STUDENT_ID = em.STUDENT_ID
WHERE em.MARK IS NOT NULL
GROUP BY s.STUDENT_ID, s.SURNAME, s.NAME
HAVING COUNT(DISTINCT em.SUBJ_ID) > 1;

/* 31. Напишите запрос, который позволяет вывести имена и идентификаторы 
всех студентов, для которых точно известно, что они проживают в городе, где нет ни одного университета. */
SELECT s.STUDENT_ID, s.SURNAME, s.NAME
FROM STUDENT s
WHERE s.CITY IS NOT NULL
  AND s.CITY NOT IN (
      SELECT u.CITY
      FROM UNIVERSITY u
      WHERE u.CITY IS NOT NULL
  );

/* 33. Напишите запрос с EXISTS, позволяющий вывести данные обо всех 
студентах, обучающихся в вузах, имеющих рейтинг выше 300. */
SELECT s.STUDENT_ID, s.SURNAME, s.NAME, s.UNIV_ID
FROM STUDENT s
WHERE EXISTS (
    SELECT 1
    FROM UNIVERSITY u
    WHERE u.UNIV_ID = s.UNIV_ID
      AND u.RATING > 300
);

/* 37. Напишите запрос, выбирающий данные о названиях университетов, 
рейтинг которых равен или превосходит рейтинг Воронежского государственного университета (ВГУ). */
SELECT UNIV_NAME, RATING, CITY
FROM UNIVERSITY
WHERE RATING >= ALL (
    SELECT RATING
    FROM UNIVERSITY
    WHERE UNIV_NAME = 'ВГУ'
);
