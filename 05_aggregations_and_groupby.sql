USE SharedDatabase;

/* 10. Напишите запрос, который позволяет подсчитать в таблице EXAM_MARKS 
количество различных предметов обучения. */
SELECT COUNT(DISTINCT SUBJ_ID) AS Количество_различных_предметов
FROM EXAM_MARKS;

/* 11. Напишите запрос, который выполняет выборку для каждого студента 
значения его идентификатора и минимальной из полученных им оценок. */
SELECT STUDENT_ID, MIN(MARK) AS Минимальная_оценка
FROM EXAM_MARKS
GROUP BY STUDENT_ID;

/* 15. Напишите запрос, который выполняет вывод данных для каждого 
конкретного дня сдачи экзамена о количестве студентов, сдававших 
экзамен в этот день. */
SELECT EXAM_DATE, COUNT(DISTINCT STUDENT_ID) AS Колво_сдавших_экзамен
FROM EXAM_MARKS
WHERE MARK IS NOT NULL
GROUP BY EXAM_DATE;

/* 16. Напишите запрос для получения среднего балла для каждого курса по 
каждому предмету. */
SELECT 
    CEILING(s.SEMESTER / 2.0) AS Курс, 
    s.SUBJ_NAME AS Предмет, 
    AVG(em.MARK * 1.0) AS Средний_балл
FROM EXAM_MARKS em
INNER JOIN SUBJECT s ON s.SUBJ_ID = em.SUBJ_ID
GROUP BY CEILING(s.SEMESTER / 2.0), s.SUBJ_NAME;

/* 17. Напишите запрос для получения среднего балла для каждого студента. */
SELECT 
    st.SURNAME AS Фамилия, 
    st.NAME AS Имя, 
    AVG(em.MARK * 1.0) AS Средний_балл
FROM EXAM_MARKS em
INNER JOIN STUDENT st ON em.STUDENT_ID = st.STUDENT_ID
GROUP BY st.STUDENT_ID, st.SURNAME, st.NAME;

/* 19. Напишите запрос для определения количества студентов, сдававших 
каждый экзамен. */
SELECT 
    em.EXAM_DATE, 
    s.SUBJ_NAME AS Предмет, 
    COUNT(DISTINCT em.STUDENT_ID) AS Колво_сдавших_студентов
FROM EXAM_MARKS em
INNER JOIN SUBJECT s ON em.SUBJ_ID = s.SUBJ_ID
WHERE em.MARK IS NOT NULL
GROUP BY em.EXAM_DATE, s.SUBJ_NAME;

/* 20. Напишите запрос для определения количества изучаемых предметов на 
каждом курсе. */
SELECT 
    CEILING(SEMESTER / 2.0) AS Курс, 
    COUNT(DISTINCT SUBJ_ID) AS Колво_предметов
FROM SUBJECT
GROUP BY CEILING(SEMESTER / 2.0);
