DELIMITER $$
CREATE TRIGGER trg_UpdateProjectStatus
BEFORE INSERT ON project
FOR EACH ROW
BEGIN
IF NEW.enddate IS NOT NULL THEN 
            SET 
	NEW.status='Completed';
END IF;
END $$

DELIMITER ;

insert into project values(7,'Banking system','2024/06/19','2024/010/25',20000.00,'Pending',NULL,1);


select * from project;



CREATE TABLE taskaudit(
logid INT AUTO_INCREMENT PRIMARY KEY,
oldtaskname VARCHAR(255),
newtaskname VARCHAR(255),
updatetime DATETIME);

DELIMITER $$
CREATE TRIGGER trg_AuditTaskChanges
AFTER UPDATE ON task
FOR EACH ROW
BEGIN
INSERT INTO taskaudit(oldtaskname,newtaskname,updatetime)
VALUES(OLD.taskname,NEW.taskname,NOW());
END $$

DELIMITER ;

update task set taskname = 'blockchain' where taskid = 16;



