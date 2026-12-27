CREATE DATABASE CugTracker;
GO
USE CugTracker;
CREATE TABLE Departments(Id int IDENTITY PRIMARY KEY, Code nvarchar(10) NOT NULL UNIQUE, Name nvarchar(60) NOT NULL, IsActive bit NOT NULL DEFAULT 1);
CREATE TABLE Customers(Id int IDENTITY PRIMARY KEY, Name nvarchar(80) NOT NULL, DeptId int NOT NULL REFERENCES Departments, Location nvarchar(60) NOT NULL, IsActive bit NOT NULL DEFAULT 1);
CREATE TABLE Processes(Id int IDENTITY PRIMARY KEY, Name nvarchar(60) NOT NULL);
CREATE TABLE Phones(Id int IDENTITY PRIMARY KEY, Imei char(15) NOT NULL UNIQUE CHECK(Imei NOT LIKE '%[^0-9]%' AND LEN(Imei)=15),
 Telephone nvarchar(20) NOT NULL, DeviceName nvarchar(60) NOT NULL, DeviceType nvarchar(30) NOT NULL, CustomerId int NOT NULL REFERENCES Customers,
 RequestedOn date NOT NULL, DeployedOn date NULL, Status nvarchar(20) NOT NULL, ProcessId int NOT NULL REFERENCES Processes,
 Issue nvarchar(200) NULL, Comment nvarchar(500) NULL, CHECK(Status<>'Deployed' OR DeployedOn IS NOT NULL));
CREATE TABLE Users(Id int IDENTITY PRIMARY KEY, Username nvarchar(40) NOT NULL UNIQUE, FullName nvarchar(80) NOT NULL, Email nvarchar(100) NOT NULL,
 Role nvarchar(20) NOT NULL, PasswordHash nvarchar(100) NOT NULL, IsActive bit NOT NULL DEFAULT 1);
INSERT Departments(Code,Name) VALUES('FIN','Finance'),('OPS','Operations');
INSERT Customers(Name,DeptId,Location) VALUES('Alex Sample',1,'Head Office'),('Jordan Demo',2,'North Branch');
INSERT Processes(Name) VALUES('New request: New line'),('Replacement: Lost'),('Replacement: Damaged'),('Repair: Screen'),('Repair: Battery'),('Termination: Staff exit');
INSERT Phones(Imei,Telephone,DeviceName,DeviceType,CustomerId,RequestedOn,DeployedOn,Status,ProcessId) VALUES('000000000000001','555-0101','Model A','Smartphone',1,'2026-11-02','2026-11-05','Deployed',1);
INSERT Users(Username,FullName,Email,Role,PasswordHash) VALUES('admin','Demo Admin','admin@example.com','Administrator','vPazxHJOt5zZs8Oa5aXmdc8kHjZi1TOyCWD+EXRhEuvFIliVFzcpWNC/v4IoVrfy');
