SELECT 
     * 
FROM 
	 task 
order by startdate;


SELECT
      count(*) as Totaltasks,
      projectid
FROM
      task
GROUP BY
       projectid
ORDER BY
       Totaltasks DESC;

SELECT 
      p.projectid,
      p.projectname,
      count(*) as Totaltasks,
      sum(p.budget) as Totalbudget
FROM task t
JOIN project p on t.projectid = p.projectid
GROUP BY p.projectid
ORDER BY Totalbudget;
      
SELECT
      *
FROM
      project
WHERE status='In Progress' AND budget BETWEEN 10000.00 AND 50000.00;


SELECT
      *
FROM
      task
WHERE startdate LIKE '2024%' AND status = 'Completed';

SELECT
  
    *
FROM
	  task
WHERE MONTH(duedate)=MONTH(curdate()+1) AND YEAR(duedate)=YEAR(curdate()) AND status = 'Pending';

SELECT 
      *
FROM task t
JOIN project p on t.projectid = p.projectid
WHERE p.projectname='Website Redesign'
AND t.priority='high';

SELECT
	 *
FROM
     project AS p
WHERE p.projectid IN (SELECT  t.projectid
				     FROM task AS t WHERE  t.duedate < curdate() AND status <>'Completed'); 
                   
SELECT
      *
FROM
	  task as t
WHERE t.projectid = (SELECT p.projectid
                     FROM project as p ORDER BY p.startdate DESC LIMIT 1);


SELECT
      *
FROM
     project as p
WHERE p.projectid IN (SELECT t.projectid
				   FROM task as t WHERE t.priority = 'High') AND p.projectid IN(SELECT t.projectid
				   FROM task as t WHERE t.priority = 'Low');

SELECT
      *
FROM
    task
WHERE taskname LIKE 'Design%';

SELECT 
      *
FROM
     task
WHERE taskname LIKE '%Review%'
AND taskname NOT LIKE 'Pre%';

SELECT
      *
FROM
     task
WHERE taskname REGEXP '[a-mA-M].{3}$';