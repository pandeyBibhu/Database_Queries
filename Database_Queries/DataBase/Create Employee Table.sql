USE DataEngineer;
GO
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender VARCHAR(10),
    Age INT CHECK (Age >= 18),
    Salary DECIMAL(12,2),
    JoiningDate DATE,
    DepartmentID INT NULL,
    City VARCHAR(50),
    ManagerID INT NULL,

    CONSTRAINT FK_Employee_Department
        FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID),

    CONSTRAINT FK_Employee_Manager
        FOREIGN KEY (ManagerID)
        REFERENCES Employee(EmployeeID)
);