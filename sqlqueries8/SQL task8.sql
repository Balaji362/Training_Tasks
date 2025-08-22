DELIMITER //

CREATE PROCEDURE errorhandling()
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION 
 BEGIN 
  ROLLBACK;
  SELECT 'ERROR WAS OCCURED SO ROLLED BACK' as message;
 END;
START TRANSACTION;
INSERT INTO project(projectname,startdate,enddate,budget,status,parentprojectid)
       VALUES('webapplication development','2024/09/28','2025/01/03',20000.00,'Inprogress',2);
       
SET @projectid = LAST_INSERT_ID();

INSERT INTO task(taskname,description,startdate,duedate,priority,status,projectid)
        VALUES('frontenddevelopment','Design for the website','2024/05/16','2024/07/18','Low','Inprogress',@projectid);
INSERT INTO task(taskname,description,startdate,duedate,priority,status,projectid)
        VALUES('server side logic','2024/06/17','2024/09/12','High','Inprogress',@projectid);
COMMIT;
END //
DELIMITER ; 

CALL errorhandling();


DELIMITER //

CREATE PROCEDURE updatetable()

BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION 
  BEGIN 
   ROLLBACK;
   SELECT 'ERROR WAS OCCURED SO ROLLED BACK' as message;
  END;
START TRANSACTION;
UPDATE project 
             SET 
		budget = 73000.00
        WHERE
        projectid = 2;

UPDATE task 
            SET
		priority = 'Low'
        WHERE
        projectid = 2;

COMMIT;
END //
DELIMITER ;

CALL updatetable();


DELIMITER //
CREATE PROCEDURE inserttask(IN task_id INT,
IN task_name varchar(255),
IN description varchar(255),
IN start_date date,
IN due_date date,
IN priority varchar(255),
IN status varchar(255),
IN project_id int)
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION 
 BEGIN 
  ROLLBACK;
  SELECT 'ERROR WAS OCCURED SO ROLLED BACK' as message;
 END;
 START TRANSACTION;

     INSERT INTO 
               task
            VALUES (task_id,task_name,description,start_date,due_date,priority,status,project_id);
	 
END // 
COMMIT;
DELIMITER ;


DELIMITER //
CREATE PROCEDURE updatetask(IN task_id INT,
IN task_name varchar(255),
IN description varchar(255),
IN start_date date,
IN due_date date,
IN priority varchar(255),
IN status varchar(255),
IN project_id int)
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION 
 BEGIN 
  ROLLBACK;
  SELECT 'ERROR WAS OCCURED SO ROLLED BACK' as message;
 END;
 START TRANSACTION;
     UPDATE task
			SET
            taskid = task_id,
            taskname = task_name,
            description = description,
            startdate = start_date,
            duedate = due_date,
            priority = priority,
            status = status,
            projectid = project_id
	WHERE taskid = task_id;
    
    IF row_count() = 0 THEN
        ROLLBACK;
		SELECT 'error in update so rollback';
	END IF;
    
END //
COMMIT;
DELIMITER ;

DELIMITER //
CREATE PROCEDURE deletetask(IN task_id INT)
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION 
 BEGIN 
  ROLLBACK;
  SELECT 'ERROR WAS OCCURED SO ROLLED BACK' as message;
 END;
 
START TRANSACTION;
    DELETE FROM 
              task
              WHERE taskid = task_id;
              
	IF row_count() = 0 THEN
        ROLLBACK;
		SELECT 'error in delete so rollback';
	END IF;
END // 
COMMIT;
DELIMITER ;


DELIMITER //
CREATE PROCEDURE selecttask()
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION 
 BEGIN 
  ROLLBACK;
  SELECT 'ERROR WAS OCCURED SO ROLLED BACK' as message;
 END;
 
START TRANSACTION;
   select * from task;
END //
COMMIT;
DELIMITER ;



CALL inserttask(17,'fullstackdevelopment','front end and backend','2024/08/09','2024/10/08','Low','Completed',17);
CALL updatetask(17,'Backend development','server side logic','2024/06/17','2024/12/09','High','Completed',17);
CALL deletetask(17);
CALL selecttask();

