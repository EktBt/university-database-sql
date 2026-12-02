USE SharedDatabase;

/* 1. Напишите запрос, выполняющий вывод находящихся в таблице EXAM_MARKS 
номеров предметов обучения, экзамены по которым сдавали между 10 и 20 января 1999 года. */
SELECT SUBJ_ID
FROM EXAM_MARKS
WHERE EXAM_DATE BETWEEN '1999-01-10' AND '1999-01-20';

/* 2. Напишите запрос, выбирающий данные обо всех предметах обучения, 
экзамены по которым сданы студентами, имеющими идентификаторы 12 и 32. */
SELECT *
FROM SUBJECT
WHERE SUBJ_ID IN (
    SELECT SUBJ_ID
    FROM EXAM_MARKS
    WHERE STUDENT_ID IN (12, 32)
);

/* 3. Напишите запрос, который выполняет вывод названий предметов обучения, 
начинающихся на букву 'И'. */
SELECT SUBJ_NAME
FROM SUBJECT
WHERE SUBJ_NAME LIKE 'И%';

/* 4. Напишите запрос, выбирающий сведения о студентах, у которых имена 
начинаются на буквы 'И' или 'С'. */
SELECT *
FROM STUDENT
WHERE NAME LIKE 'И%' OR NAME LIKE 'С%';

/* 5. Напишите запрос для выбора из таблицы EXAM_MARKS записей, 
для которых отсутствуют значения оценок (поле MARK). */
SELECT *
FROM EXAM_MARKS
WHERE MARK IS NULL;

/* 6. Напишите запрос, выполняющий вывод из таблицы EXAM_MARKS записей, 
для которых в поле MARK проставлены значения оценок. */
SELECT *
FROM EXAM_MARKS
WHERE MARK IS NOT NULL;
