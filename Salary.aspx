
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Salary.aspx.cs" Inherits="EmployeeMangmentSystem.Salary" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Salary Module</title>

    <style>
    :root {
    --bg: #f1f5f9;
    --card: #ffffff;
    --text: #1f2937;
    --border: #e5e7eb;

    --primary: #22c55e;
    --primary-hover: #16a34a;

    --warning: #f59e0b;
    --danger: #ef4444;
    --info: #3b82f6;
}

body {
    font-family: Arial;
    background: var(--bg);
    margin: 0;
    color: var(--text);
}

.container {
    width: 90%;
    margin: 30px auto;
    padding: 25px;
    background: var(--card);
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

input {
    padding: 10px;
    margin: 6px;
    width: 220px;
    border-radius: 6px;
    border: 1px solid var(--border);
    outline: none;
    transition: 0.2s;
}

input:focus {
    border-color: var(--info);
    box-shadow: 0 0 0 2px rgba(59,130,246,0.15);
}

.btn {
    padding: 10px 16px;
    background: var(--primary);
    border: none;
    color: white;
    cursor: pointer;
    border-radius: 6px;
    transition: 0.2s;
}

.btn:hover {
    background: var(--primary-hover);
}

table {
    width: 100%;
    margin-top: 20px;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
}

th {
    background: #f8fafc;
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

.edit, .delete {
    border: none;
    padding: 4px 6px;
    font-size: 12px;
    border-radius: 4px;
    cursor: pointer;
    margin: 2px;

    width: 50px;       
    display: inline-block;
    text-align: center;
}

.edit {
    background: var(--warning);
    color: white;
}

.edit:hover {
    background: #d97706;
}

.delete {
    background: var(--danger);
    color: white;
}

.delete:hover {
    background: #dc2626;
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

    <h2>Salary Management</h2>

    <asp:HiddenField ID="hdnId" runat="server" />

    <asp:TextBox ID="txtEmpName" runat="server" placeholder="Employee Name"></asp:TextBox>

    <asp:TextBox ID="txtBasic" runat="server" placeholder="Basic Salary"></asp:TextBox>

    <asp:TextBox ID="txtBonus" runat="server" placeholder="Bonus"></asp:TextBox>

    <asp:TextBox ID="txtDeduction" runat="server" placeholder="Deduction"></asp:TextBox>

    <asp:Button ID="btnSave" runat="server" Text="Save Salary" CssClass="btn" OnClick="btnSave_Click" />

    <br />

    <asp:GridView ID="gvSalary" runat="server" AutoGenerateColumns="False" OnRowCommand="gvSalary_RowCommand">
        <Columns>

            <asp:BoundField DataField="Id" HeaderText="ID" />
            <asp:BoundField DataField="EmployeeName" HeaderText="Employee Name" />
            <asp:BoundField DataField="BasicSalary" HeaderText="Basic Salary" />
            <asp:BoundField DataField="Bonus" HeaderText="Bonus" />
            <asp:BoundField DataField="Deduction" HeaderText="Deduction" />
            <asp:BoundField DataField="NetSalary" HeaderText="Net Salary" />

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>

                    <asp:Button runat="server" Text="Edit"
                        CommandName="EditSal"
                        CommandArgument='<%# Eval("Id") %>' CssClass="edit" />

                    <asp:Button runat="server" Text="Delete"
                        CommandName="DeleteSal"
                        CommandArgument='<%# Eval("Id") %>' CssClass="delete" />

                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>

</div>
    <asp:Button ID="btnBack" runat="server"
    Text="← Back to Dashboard"
    CssClass="backBtn"
    OnClick="btnBack_Click" />

</form>
</body>
</html>
