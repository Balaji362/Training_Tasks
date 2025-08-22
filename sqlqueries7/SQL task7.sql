CREATE VIEW vw_ActiveProjects AS
SELECT * FROM project
WHERE enddate IS NULL;

SELECT * FROM vw_ActiveProjects;


CREATE VIEW vw_HighPriorityTasks AS
SELECT * FROM task
WHERE priority = 'High';

SELECT * FROM vw_HighPriorityTasks;


DELIMITER //

CREATE PROCEDURE iteratesproject()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE project_name VARCHAR(255);
    DECLARE active_projects CURSOR FOR 
        SELECT projectname FROM project WHERE enddate IS NULL;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN active_projects;

    read_loop: LOOP
        FETCH active_projects INTO project_name;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        SELECT project_name AS Activeprojects;
    END LOOP;
    CLOSE active_projects;
END //

DELIMITER ;

CALL iteratesproject();

DELIMITER //
CREATE PROCEDURE iteratestask()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE task_id INT;
    DECLARE task_updates CURSOR FOR 
        SELECT taskid FROM task WHERE duedate<curdate() AND status <> 'Completed';
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN task_updates;

    read_loop: LOOP
        FETCH  task_updates INTO task_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        UPDATE task 
                 SET status = 'Overdue'
                 WHERE taskid = task_id;
    END LOOP;
    CLOSE task_updates;
END //

DELIMITER ;

CALL iteratestask();




