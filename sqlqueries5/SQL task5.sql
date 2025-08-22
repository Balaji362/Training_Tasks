DELIMITER //
CREATE PROCEDURE managetask(IN action varchar(255),
IN task_id INT,
IN task_name varchar(255),
IN description varchar(255),
IN start_date date,
IN due_date date,
IN priority varchar(255),
IN status varchar(255),
IN project_id int)

BEGIN
     IF action = 'insert' THEN
     INSERT INTO 
               task
            VALUES (task_id,task_name,description,start_date,due_date,priority,status,project_id);
	 
     ELSEIF action = 'update' THEN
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
    
	ELSEIF action = 'delete' THEN
    DELETE FROM 
              task
              WHERE taskid = task_id;
              
	END IF;
END //

DELIMITER ; 


CALL managetask('insert',17,'blockchain','develop using blockchain','2024/03/05','2024/05/07','High','Completed',1);
CALL managetask('update',16,'blockchain','develop using blockchain','2024/03/05','2024/05/24','High','Completed',1);
CALL managetask('delete',17,null,null,null,null,null,null,null);


DELIMITER //
CREATE procedure alltask()
BEGIN
    SELECT * FROM task;
END //

DELIMITER ;

CALL alltask();






