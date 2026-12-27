# CUG Tracker System

This is a sample version based on a system I worked on during my internship at a company. It follows similar functionality and layout. Due to confidentiality purpose, this separate sample version was created, using made-up data.

## Languages
- ASP.NET Web Forms
- C#
- SQL Server (T-SQL)
- HTML, CSS and a little JavaScript
  
## Features
- Login with hashed passwords
- Dashboard
- Manage phones, customers, departments and users
- View distributed phones
- Administrator, Data entry and Viewer roles

## Requirements
- Windows
- SQL Server Express (`.\SQLEXPRESS`)
- SQL Server Management Studio (SSMS)
- Visual Studio, or VS Code with IIS Express

## Setup

### 1. Create the database
Open SSMS, connect to `.\SQLEXPRESS`, open `database.sql` and run it (F5).

### 2. Check the connection string
In `Web.config`, make sure the connection string contains:

```
Data Source=.\SQLEXPRESS
```

If you use a different SQL Server, enter its name instead.

### 3. Run the website

**Visual Studio:** choose **File > Open > Web Site** (not "Open Project"), pick this folder, open `Login.aspx` and press F5.

**VS Code:** open this folder, then run this in a PowerShell terminal:

```powershell
& "C:\Program Files\IIS Express\iisexpress.exe" /path:"$PWD" /port:8080
```

Then open http://localhost:8080/Login.aspx in your browser.

## Login
- Username: `admin`
- Password: `ChangeMe123!`

Change this password on the Users page after your first login.

Passwords need at least 8 characters. When editing a user, leave the password box empty to keep the old one.
