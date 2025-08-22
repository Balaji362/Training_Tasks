SELECT 
      t.*,
      p.*
FROM task as t
JOIN project as p ON t.projectid = p.projectid;

SELECT
      p.*,
      t.*
FROM project as p
LEFT JOIN task as t ON p.projectid = t.projectid;

SELECT 
      t.*,
      p.*
FROM project as p
RIGHT JOIN task as t ON p.projectid = t.projectid; 

ALTER TABLE project
ADD COLUMN parentprojectid INT NULL;

SELECT 
      p1.projectid as parentprojectid,
      p1.projectname as parentprojectname,
      p2.projectid as childprojectid,
      p2.projectname as childprojectname
FROM project as p1
JOIN project as p2
WHERE p1.projectid = p2.parentprojectid;

SELECT NOW();
-- SELECT CURDATE();
-- SELECT CURTIME();

SELECT EXTRACT(MONTH FROM "2024-08-01"); 
SELECT EXTRACT(YEAR FROM "2025-01-31");
SELECT EXTRACT(DAY FROM "2025-01-31");

SELECT DATEDIFF('2025-01-31','2024-08-01') AS datedifference;

SELECT DATE_FORMAT('2024-09-15', '%y-%m-%d') as formatteddate;


SELECT
     t.taskname,
     p.projectname,
     p.projectid
FROM 
	project as p
INNER JOIN task as t ON p.projectid = t.projectid;