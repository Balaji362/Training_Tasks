ALTER TABLE project
ADD COLUMN description VARCHAR(255) NOT NULL; 

ALTER TABLE project
RENAME COLUMN description to projectdescription; 

ALTER TABLE project
MODIFY COLUMN projectdescription VARCHAR(255) NULL;











