USE DataEngineer;
GO
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL,
    Location VARCHAR(100),
    Budget DECIMAL(15,2),
    EstablishedDate DATE
);