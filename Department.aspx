<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Department.aspx.cs" Inherits="EmployeeMangmentSystem.Department" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Department Module</title>

    <style>
        :root {
    --bg: #eef2f7;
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
    color: var(--text);
    margin: 0;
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
    width: 250px;
    border-radius: 6px;
    border: 1px solid var(--border);
    outline: none;
}

input:focus {
    border-color: #6366f1;
    box-shadow: 0 0 0 2px rgba(99,102,241,0.15);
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
    background: #f1f5f9;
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
    width: auto;
    min-width: 45px;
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

            <h2>Department Management</h2>

            <asp:HiddenField ID="hdnId" runat="server" />

            <asp:TextBox ID="txtDeptName" runat="server" placeholder="Department Name"></asp:TextBox>
            <asp:TextBox ID="txtLocation" runat="server" placeholder="Location"></asp:TextBox>

            <asp:Button ID="btnSave" runat="server" Text="Save Department" CssClass="btn" OnClick="btnSave_Click" />

            <br />

            <asp:GridView ID="gvDepartment" runat="server" AutoGenerateColumns="False" OnRowCommand="gvDepartment_RowCommand">
                <Columns>

                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="DepartmentName" HeaderText="Department Name" />
                    <asp:BoundField DataField="Location" HeaderText="Location" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>

                            <asp:Button runat="server" Text="Edit"
                                CommandName="EditDept"
                                CommandArgument='<%# Eval("Id") %>' CssClass="edit" />

                            <asp:Button runat="server" Text="Delete"
                                CommandName="DeleteDept"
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
