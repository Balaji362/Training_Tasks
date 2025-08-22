CREATE TABLE project(projectid INT PRIMARY KEY AUTO_INCREMENT,
projectname VARCHAR(255) UNIQUE,
startdate DATE,
enddate DATE,
budget FLOAT,
status VARCHAR(255) DEFAULT 'Not Started',
CHECK (enddate > startdate)); 

CREATE TABLE task(taskid INT PRIMARY KEY AUTO_INCREMENT,
taskname VARCHAR(255),
description VARCHAR(255),
startdate DATE,
duedate DATE,
priority ENUM('Low', 'Medium', 'High') NOT NULL,
status VARCHAR(255) DEFAULT 'Pending',
projectid INT,
FOREIGN KEY(projectid) REFERENCES project(projectid),
CHECK (duedate > startdate));


INSERT INTO project(projectname, startdate, enddate, budget, status)
VALUES 
    ('Website Redesign', '2024-08-01', '2025-01-31', 15000.00, 'In Progress'),
    ('Mobile App Development', '2024-09-15', '2025-03-14', 25000.00, 'Not Started'),
    ('Market Research', '2024-07-01', '2024-09-30', 10000.00, 'Completed'),
    ('Annual Report Preparation', '2025-01-01', '2025-12-31', 12000.00, 'In Progress');

INSERT INTO task(taskname, description, startdate, duedate, priority, status, projectid)
VALUES 
    ('Initial Design', 'Design phase for the new website', '2024-08-02', '2024-09-30', 'High', 'Completed', 1),
    ('UI Development', 'Development of user interface components', '2024-10-01', '2024-12-31', 'Medium', 'In Progress', 1),
    ('Quality Assurance', 'Testing and quality assurance', '2025-01-01', '2025-02-28', 'High', 'Pending', 1),
    ('API Development', 'Developing APIs for the mobile app', '2024-09-16', '2024-11-30', 'Medium', 'Completed', 2),
    ('Beta Testing', 'Conducting beta testing for the mobile app', '2025-01-01', '2025-02-28', 'High', 'In Progress', 2),
    ('Survey Analysis', 'Analyzing market research surveys', '2024-07-02', '2024-08-15', 'Low', 'Completed', 3),
    ('Report Drafting', 'Drafting the final report based on research', '2024-08-16', '2024-09-29', 'Medium', 'Pending', 3),
    ('Financial Statements', 'Preparing financial statements for the annual report', '2025-01-02', '2025-06-30', 'High', 'In Progress', 4),
    ('Final Review', 'Final review and submission of the annual report', '2025-07-01', '2025-12-31', 'High', 'Pending', 4),
    ('Client Feedback Incorporation', 'Incorporating feedback from the client into the project', '2024-09-01', '2024-10-15', 'Medium', 'In Progress', 1),
    ('Launch Preparation', 'Preparing for the official launch of the mobile app', '2025-02-01', '2025-03-01', 'High', 'Pending', 2);