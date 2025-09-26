<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Project.Page.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Employee Health Surveillance System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #7bf36c 0%, #6078ff 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .glass-select {
            background: rgba(255, 255, 255, 0.18);
            backdrop-filter: blur(8px);
            border-radius: 16px;
            border: 1.5px solid rgba(255,255,255,0.32);
            box-shadow: 0 2px 8px rgba(31,38,135,0.07);
            color: #222;
            font-weight: 500;
        }

            .glass-select:focus {
                border-color: #32ded4;
                box-shadow: 0 0 0 0.2rem rgba(50,222,212,0.25);
                outline: none;
            }

            .glass-select option {
                background: rgba(255,255,255,0.55);
                color: #222;
            }

        .glass-card {
            background: rgba(255,255,255,0.18);
            border-radius: 24px;
            box-shadow: 0 4px 32px 0 rgba(31,38,135,0.29);
            border: 1px solid rgba(255,255,255,0.32);
            padding: 48px 40px;
            width: 100%;
            max-width: 430px;
            backdrop-filter: blur(8px);
            color: #fff;
        }

        .gradient-btn {
            background: #5433ff;
            border: none;
            color: #fff;
            font-weight: 600;
            padding: 12px 0;
            width: 100%;
            border-radius: 24px;
            box-shadow: 0 2px 6px rgba(0,0,0,.11);
            transition: box-shadow 0.2s;
        }

            .gradient-btn:hover {
                box-shadow: 0 4px 14px rgba(0,0,0,.16);
            }

        .form-control {
            border-radius: 16px;
            border: 1.5px solid rgba(160,160,160,0.22);
            background: rgba(255,255,255,0.65);
            margin-bottom: 16px;
            color: #222;
        }

            .form-control:focus {
                box-shadow: none;
                border-color: #32ded4;
            }

        .toggle-link {
            margin-top: 16px;
        }

            .toggle-link a {
                color:   #6078ff;
                font-weight: 500;
                text-decoration: none;
            }

                .toggle-link a:hover {
                    text-decoration: underline;
                }
    </style>
</head>
<body>

    <div class="glass-card text-center">
        <!-- Login Form -->
        <div id="loginForm">
            <img src="../image/logo.png" alt="Logo" class="img-fluid mb-3" style="width: 200px;" />
            <form id="loginFormElement" runat="server">
                <asp:TextBox ID="txt_user" runat="server"  type="text" class="form-control" placeholder="User" required></asp:TextBox>
                <asp:TextBox ID="txt_password" runat="server"  type="password" class="form-control" placeholder="Password" required></asp:TextBox>
                <asp:Button ID="login_btn" runat="server" CssClass="gradient-btn mt-2"  Text="Login" OnClick="login_btn_Click"/>
      <div class="toggle-link">
          <p class="mb-0">
            New user?
              <asp:LinkButton ID="LinkButton1" runat="server" CausesValidation="false" CssClass="text-primary"> Register here</asp:LinkButton>
              </p>
             </div>
                </div>
            </form>
</body>
</html>


