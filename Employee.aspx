<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="EmployeeMangmentSystem.Employee" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Employee Module</title>

    <style>
        :root {
            --primary: #6d28d9;
            --primary-hover: #7c3aed;
            --bg: #eef2f7;
            --card: #ffffff;
            --text: #1f2937;
            --border: #e5e7eb;
            --warning: #f59e0b;
            --danger: #ef4444;
            --info: #3b82f6;
        }

        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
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
                border-color: var(--primary);
                box-shadow: 0 0 0 2px rgba(109, 40, 217, 0.15);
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
            margin-top: 25px;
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
            padding: 10px 16px;
            cursor: pointer;
            margin-bottom: 20px;
            border-radius: 6px;
            transition: 0.2s;
        }

            .backBtn:hover {
                background: #2563eb;
            }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h2>Employee Management</h2>

            <asp:HiddenField ID="hdnId" runat="server" />

            <asp:TextBox ID="txtName" runat="server" placeholder="Name"></asp:TextBox>
            <asp:TextBox ID="txtDept" runat="server" placeholder="Department"></asp:TextBox>
            <asp:TextBox ID="txtEmail" runat="server" placeholder="Email"></asp:TextBox>
            <asp:TextBox ID="txtSalary" runat="server" placeholder="Salary"></asp:TextBox>

            <asp:Button ID="btnSave" runat="server" Text="Save Employee" CssClass="btn" OnClick="btnSave_Click" />

            <br />

            <asp:GridView ID="gvEmployee" runat="server" AutoGenerateColumns="False" OnRowCommand="gvEmployee_RowCommand">
                <Columns>

                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="Name" HeaderText="Name" />
                    <asp:BoundField DataField="Department" HeaderText="Department" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Salary" HeaderText="Salary" />

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>

                            <asp:Button runat="server" Text="Edit"
                                CommandName="EditEmp"
                                CommandArgument='<%# Eval("Id") %>' CssClass="edit" />

                            <asp:Button runat="server" Text="Delete"
                                CommandName="DeleteEmp"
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
