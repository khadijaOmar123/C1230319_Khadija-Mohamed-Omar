USE BrightSmiles;
GO

IF OBJECT_ID('Users', 'U') IS NULL
BEGIN
    CREATE TABLE Users(
        UserId INT PRIMARY KEY IDENTITY(1,1),
        FullName VARCHAR(100) NOT NULL,
        Email VARCHAR(100) NOT NULL UNIQUE,
        Password VARCHAR(100) NOT NULL,
        Role VARCHAR(20) NOT NULL CHECK (Role IN ('Admin', 'User'))
    );
END;
GO

IF OBJECT_ID('Admins', 'U') IS NULL
BEGIN
    CREATE TABLE Admins(
        AdminId INT PRIMARY KEY IDENTITY(1,1),
        UserId INT NOT NULL UNIQUE,
        AdminTitle VARCHAR(100) DEFAULT 'System Admin',

        FOREIGN KEY (UserId) REFERENCES Users(UserId)
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'admin@brightsmiles.com')
BEGIN
    INSERT INTO Users (FullName, Email, Password, Role)
    VALUES ('BrightSmiles Admin', 'admin@brightsmiles.com', 'Admin@123', 'Admin');
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM Admins a
    INNER JOIN Users u ON u.UserId = a.UserId
    WHERE u.Email = 'admin@brightsmiles.com'
)
BEGIN
    INSERT INTO Admins (UserId, AdminTitle)
    SELECT UserId, 'System Admin'
    FROM Users
    WHERE Email = 'admin@brightsmiles.com';
END;
GO

IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'ibrahim@brightclean.com')
BEGIN
    INSERT INTO Users (FullName, Email, Password, Role)
    VALUES ('Ibrahim Ali', 'ibrahim@brightclean.com', 'user123', 'User');
END;
GO
