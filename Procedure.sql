USE mydb
GO

DROP TABLE IF EXISTS Employees

CREATE TABLE [Employees] (
    [ID] INT PRIMARY KEY IDENTITY,
    [Name] NVARCHAR(50),
    [Position] NVARCHAR(50),
    [Department] NVARCHAR(50)
);

CREATE TABLE [EmployeeDetails] (
    [ID] INT PRIMARY KEY IDENTITY,
    [EmployeeID] INT FOREIGN KEY REFERENCES [Employees]([ID]),
    [Email] NVARCHAR(50),
    [PhoneNumber] NVARCHAR(15)
);

GO

CREATE PROC AddEmployee 
@name NVARCHAR(30), @position NVARCHAR(50), @department NVARCHAR(50), @email NVARCHAR(50), @phoneNumber NVARCHAR(50)
AS 
BEGIN
INSERT INTO Employees(Name, Position, Department) VALUES(@name, @position, @department)

DECLARE @employeeId INT
SET @employeeId = SCOPE_IDENTITY();

INSERT INTO EmployeeDetails(EmployeeID, Email, PhoneNumber)
VALUES(@employeeId, @email, @phoneNumber);

END

EXEC AddEmployee  'Ivan', 'Manager', 'IT', 'ivan@gmail.com', '0954352265'

GO


CREATE PROC GetInfo AS 
SELECT * FROM Employees JOIN EmployeeDetails ON Employees.ID = EmployeeDetails.EmployeeID

EXEC GetInfo

GO


CREATE PROCEDURE UpdateEmployee
@ID INT, @Name NVARCHAR(50), @Position NVARCHAR(50), @Department NVARCHAR(50), @Email NVARCHAR(50), @PhoneNumber NVARCHAR(50) AS
BEGIN
UPDATE Employees
SET Name = @Name, Position = @Position, Department = @Department WHERE ID = @ID

UPDATE EmployeeDetails
SET Email = @Email, PhoneNumber = @PhoneNumber WHERE EmployeeID = @ID;
END

EXEC UpdateEmployee 1, 'Milena', 'Developer', 'IT', 'milena@gmail.com', '09564533425'

GO


CREATE PROCEDURE DeleteEmployee @ID INT AS 
BEGIN
DELETE FROM EmployeeDetails WHERE EmployeeID = @ID

DELETE FROM Employees WHERE ID = @ID;
END;

EXEC DeleteEmployee 1

GO


CREATE PROCEDURE FindEmployees @Department NVARCHAR(50) = NULL, @Position NVARCHAR(50) = NULL AS
BEGIN
SELECT * FROM Employees WHERE (@Department IS NULL OR Department = @Department) AND
(@Position IS NULL OR Position = @Position);
END;

EXEC FindEmployees @Department = 'IT'

EXEC FindEmployees @Department = 'IT', @Position = 'Developer'

GO


CREATE PROCEDURE GetEmployeeData @Name NVARCHAR(50) OUTPUT, @Phone NVARCHAR(50) OUTPUT AS
BEGIN
SELECT TOP 1 @Name = Employees.Name, @Phone = EmployeeDetails.PhoneNumber FROM Employees
JOIN EmployeeDetails ON Employees.ID = EmployeeDetails.EmployeeID;
END;


DECLARE @EmpName NVARCHAR(50);
DECLARE @EmpPhone NVARCHAR(50);

EXEC GetEmployeeData @Name = @EmpName OUTPUT, @Phone = @EmpPhone OUTPUT
SELECT @EmpName AS Name, @EmpPhone AS Phone;




