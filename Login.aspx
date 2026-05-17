
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="EmployeeMangmentSystem.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - Employee System</title>
    <style>
     :root {
    --primary: #6d28d9;
    --primary-hover: #7c3aed;

    --bg1: #f8fafc;
    --bg2: #e2e8f0;

    --card: #1e293b;

    --text-main: #f1f5f9;
    --text-soft: #e2e8f0;
    --text-muted: #94a3b8;

    --input-bg: #0f172a;
    --border: #334155;

    --error: #ef4444;
}

body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background: linear-gradient(135deg, #e2e8f0 0%, #d1d5db 50%, #c7d2fe 100%);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.box {
    width: 420px;
    padding: 45px 40px;
    border-radius: 12px;
    background: var(--card);
    color: var(--text-soft);
    box-shadow: 0 20px 50px rgba(0,0,0,0.25);
}

.box h2 {
    text-align: center;
    margin-bottom: 30px;
    font-weight: 600;
    color: var(--text-main);
}

input {
    width: 100%;
    padding: 14px;
    margin: 12px 0;
    border-radius: 8px;
    border: 1px solid var(--border);
    background: var(--input-bg);
    color: var(--text-main);
    font-size: 14px;
    outline: none;
    transition: 0.2s ease;
}

input::placeholder {
    color: var(--text-muted);
}

input:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.25);
}

.btn {
    width: 100%;
    padding: 14px;
    margin-top: 18px;
    border-radius: 8px;
    border: none;
    background: var(--primary);
    color: #ffffff;
    font-weight: 600;
    font-size: 15px;
    cursor: pointer;
    transition: 0.25s ease;
}

.btn:hover {
    background: var(--primary-hover);
}

.error {
    color: var(--error);
    font-size: 13px;
    text-align: center;
    margin-bottom: 10px;
    display: block;
}
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="box">
            <h2><b><i>Employee Management System</i></b></h2>
            <h2>Login</h2>

            <asp:Label ID="lblMsg" runat="server" CssClass="error"></asp:Label>

            <asp:TextBox ID="txtUser" runat="server" placeholder="Username"></asp:TextBox>
            <asp:TextBox ID="txtPass" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>

            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
        </div>
    </form>
</body>
</html>