CREATE TABLE [dbo].[Players]
(
	[Name] NVARCHAR(50) NOT NULL PRIMARY KEY, 
    [Surname] NVARCHAR(50) NOT NULL, 
    [StudentNo] INT NOT NULL, 
    [Gender] NVARCHAR(50) NOT NULL, 
    [SportingCode] NVARCHAR(50) NOT NULL, 
    [StartDate] DATE NOT NULL
)
