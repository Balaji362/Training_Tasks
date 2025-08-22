

IF OBJECT_ID('tempdb..#LocalTempTable') IS NOT NULL
    DROP TABLE #LocalTempTable;

CREATE TABLE #LocalTempTable(
          ID INT IDENTITY(1, 1),
	  Name NVARCHAR(100),
	  startdate DATE,
	  priority NVARCHAR(20));

INSERT INTO #LocalTempTable VALUES('Survey Analysis','2024-07-02','Low');

SELECT * FROM  #LocalTempTable;

IF OBJECT_ID('tempdb..##GlobalTempTable') IS NOT NULL
    DROP TABLE ##GlobalTempTable;

CREATE TABLE ##GlobalTempTable(
           ID INT IDENTITY(1, 1),
	   projectname VARCHAR(100),
	   budget DECIMAL(18, 2),
	   priority NVARCHAR(20));

INSERT INTO ##GlobalTempTable (projectname,budget,priority)
                               SELECT 
				     p.projectname,
				     p.budget,
				     t.priority
			       FROM
				     project p
			       JOIN task t ON t.projectid = p.projectid
			       WHERE t.priority = 'Medium';

SELECT * FROM ##GlobalTempTable;

DECLARE @TableVariable TABLE(TaskID INT IDENTITY(1, 1),
taskname VARCHAR(100),
duedate DATE,
priority NVARCHAR(20))

INSERT INTO @TableVariable (taskname,duedate,priority)
                            SELECT 
				  taskname,
				  duedate,
				  priority
			    FROM
				  task
			    WHERE priority = 'High';

SELECT * FROM  @TableVariable;


