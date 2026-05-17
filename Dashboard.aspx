<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EmployeeMangmentSystem.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Dashboard - Employee Management System</title>

    <style>
        :root {
            --bg: #f1f5f9;
            --card: #ffffff;
            --text: #1f2937;
            --primary: #6d28d9;
            --primary-hover: #7c3aed;
            --danger: #ef4444;
        }

        body {
            margin: 0;
            font-family: Arial;
            background: var(--bg);
            color: var(--text);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .header {
            background: #1e293b;
            color: white;
            padding: 18px;
            text-align: center;
            font-size: 22px;
            position: relative;
        }

        .logout {
            position: absolute;
            right: 20px;
            top: 12px;
            background: var(--danger);
            border: none;
            color: white;
            padding: 8px 14px;
            cursor: pointer;
            border-radius: 6px;
            font-size: 13px;
        }

            .logout:hover {
                background: #dc2626;
            }

        .container {
            flex: 10;

            display: flex;
            justify-content: center;
            align-items: center;
            gap: 25px;
            flex-wrap: wrap;
            padding: 30px;
        }

        .card {
            width: 220px;
            height: 130px;
            background: var(--card);
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            color: var(--text);
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            transition: 0.25s ease;
        }

            .card:hover {
                transform: translateY(-6px) scale(1.05);
                color: var(--primary);
                box-shadow: 0 15px 30px rgba(0,0,0,0.12);
            }

            .card:active {
                transform: scale(0.97);
            }
    </style>

</head>

<body>
    <form id="form1" runat="server">

        <div class="header">
            Employee Management Dashboard

            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout" OnClick="btnLogout_Click" />
        </div>

        <div class="container">

            <asp:Button ID="btnEmployee" runat="server" Text="Employee Module" CssClass="card" OnClick="btnEmployee_Click" />
            <asp:Button ID="btnDepartment" runat="server" Text="Department Module" CssClass="card" OnClick="btnDepartment_Click" />
            <asp:Button ID="btnAttendance" runat="server" Text="Attendance Module" CssClass="card" OnClick="btnAttendance_Click" />
            <asp:Button ID="btnSalary" runat="server" Text="Salary Module" CssClass="card" OnClick="btnSalary_Click" />
            <asp:Button ID="btnReport" runat="server" Text="Report Module" CssClass="card" OnClick="btnReport_Click" />

        </div>

    </form>
</body>
</html>








