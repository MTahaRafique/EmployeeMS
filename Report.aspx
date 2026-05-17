<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Report.aspx.cs" Inherits="EmployeeMangmentSystem.Report" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Report Module</title>

    <style>
        :root {
    --bg: #f1f5f9;
    --card: #ffffff;
    --text: #1f2937;
    --border: #e5e7eb;

    --header: #f8fafc;
    --info: #3b82f6;
}

body {
    font-family: Arial;
    background: var(--bg);
    color: var(--text);
    margin: 0;
}

.container {
    width: 95%;
    margin: 30px auto;
    padding: 20px;
}

h2 {
    text-align: center;
    margin-bottom: 30px;
}

.section {
    margin-bottom: 40px;
    background: var(--card);
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.06);
}

.section h3 {
    margin-bottom: 15px;
    color: #374151;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
}

th {
    background: var(--header);
    color: #374151;
    font-weight: 600;
}
th, td {
    padding: 10px;
    border-bottom: 1px solid var(--border);
    text-align: center;
}

tr:hover {
    background: #f9fafb;
}

.backBtn {
    background: var(--info);
    color: white;
    border: none;
    padding: 10px 15px;
    cursor: pointer;
    margin: 20px;
    border-radius: 6px;
}

.backBtn:hover {
    background: #2563eb;
}
    </style>

</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h2>Complete System Report</h2>

            <div class="section">
                <h3>Employee Report</h3>
                <asp:GridView ID="gvEmployee" runat="server"></asp:GridView>
            </div>

            <div class="section">
                <h3>Department Report</h3>
                <asp:GridView ID="gvDepartment" runat="server"></asp:GridView>
            </div>

            <div class="section">
                <h3>Attendance Report</h3>
                <asp:GridView ID="gvAttendance" runat="server"></asp:GridView>
            </div>

            <div class="section">
                <h3>Salary Report</h3>
                <asp:GridView ID="gvSalary" runat="server"></asp:GridView>
            </div>

        </div>
        <asp:Button ID="btnBack" runat="server"
            Text="← Back to Dashboard"
            CssClass="backBtn"
            OnClick="btnBack_Click" />

    </form>
</body>
</html>
