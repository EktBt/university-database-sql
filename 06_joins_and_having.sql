USE SharedDatabase;

/* 47. Напишите запрос, который выполняет вывод данных о фамилиях 
студентов, сдававших экзамены, вместе с наименованиями каждого 
сданного ими предмета обучения. */
SELECT s.SURNAME, subj.SUBJ_NAME
FROM EXAM_MARKS em
INNER JOIN STUDENT s ON em.STUDENT_ID = s.STUDENT_ID
INNER JOIN SUBJECT subj ON em.SUBJ_ID = subj.SUBJ_ID
WHERE em.MARK IS NOT NULL;

/* 49. Напишите запрос на выдачу данных о названиях всех предметов, по 
которым студенты получили только хорошие (4 и 5) оценки. В выходных 
данных должны быть приведены фамилии студентов, названия предметов 
и оценка. */
SELECT s.SURNAME, subj.SUBJ_NAME, em.MARK
FROM EXAM_MARKS em
INNER JOIN STUDENT s ON em.STUDENT_ID = s.STUDENT_ID
INNER JOIN SUBJECT subj ON em.SUBJ_ID = subj.SUBJ_ID
WHERE em.MARK IN (4, 5) 
  AND em.SUBJ_ID IN (
      SELECT SUBJ_ID
      FROM EXAM_MARKS
      WHERE MARK IS NOT NULL
      GROUP BY SUBJ_ID
      HAVING MIN(MARK) >= 4
  );

/* 50. Напишите запрос, который выполняет вывод списка университетов с 
рейтингом, превышающим 300, вместе со значением максимального 
размера стипендии, получаемой студентами в этих университетах. */
SELECT 
    u.UNIV_NAME, 
    u.RATING, 
    MAX(s.STIPEND) AS MAX_STIPEND
FROM UNIVERSITY u
LEFT JOIN STUDENT s ON u.UNIV_ID = s.UNIV_ID
WHERE u.RATING > 300
GROUP BY u.UNIV_ID, u.UNIV_NAME, u.RATING;
