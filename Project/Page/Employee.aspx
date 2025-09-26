<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="Project.Page.Employee" MasterPageFile="~/Page/navigation.master" %>

<asp:Content ID="body" ContentPlaceHolderID="Head" runat="server">
    <style>
        /* ================= Content ================= */
        .content {
            margin-left: 220px;
            padding: 2rem;
            transition: margin-left 0.3s ease-in-out;
            min-height: 1vh;
            overflow-x: hidden;
        }

        /* ================= Card ================= */
        .card {
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.05);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .card h4 {
            font-weight: 600;
            color: #276749;
            margin-bottom: 1.5rem;
        }

        /* Profile Images */
        #employeeCard img,
        #imgPreview {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #ddd;
            margin-bottom: 1rem;
        }

        /* Inputs & Labels */
        .card label {
            font-weight: 500;
            color: #1d4044;
        }

        .card .form-control,
        .card .form-select {
            border: 1px solid #ccc;
            padding: 0.5rem 0.75rem;
            border-radius: 6px;
            transition: border 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
        }

        .card .form-control:focus,
        .card .form-select:focus {
            border-color: #38a169;
            box-shadow: 0 0 0 0.2rem rgba(56, 161, 105, 0.25);
            outline: none;
        }

        /* Buttons */
        .btn-register {
            background-color: #6A5ACD;
            color: #fff;
            font-weight: 500;
            border: none;
            border-radius: 6px;
            padding: 0.5rem 1rem;
            transition: background-color 0.3s ease-in-out;
        }

        .btn-register:hover {
            background-color: #5848c2;
            color: #fff;
        }

        .btn-secondary {
            background-color: #e2e8f0;
            color: #1a202c;
            border: none;
        }

        .btn-secondary:hover {
            background-color: #cbd5e0;
        }

        /* ================= Mobile Responsive ================= */
        @media (max-width: 767.98px) {
            .content {
                margin-left: 0;
                padding: 1rem;
            }

            .card {
                width: 100%;
                padding: 1rem;
                margin: 1rem 0;
            }

            .card .form-control,
            .card .form-select {
                font-size: 0.95rem;
                width: 100%;
            }

            .card .btn {
                width: 100%;
                margin-bottom: 0.5rem;
            }

            #employeeCard img,
            #imgPreview {
                width: 100px;
                height: 100px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="Maincontent" runat="server">

    <!-- Header -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
        <h3 class="mb-2 mb-md-0">Employee Profile</h3>

        <div class="d-flex flex-wrap align-items-center gap-2">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control w-auto" placeholder="Search Employee..." />
            <asp:LinkButton ID="lnkOpenRegister" runat="server" CssClass="btn btn-register">
                + Register New Employee
            </asp:LinkButton>
        </div>
    </div>
    <!-- Employee Card -->
    <div id="employeeCard" runat="server" class="d-none text-center mb-4">
        <asp:Image ID="imgProfilePic" runat="server" CssClass="rounded-circle mb-3"
            Width="120px" Height="120px" ImageUrl="https://via.placeholder.com/120" />
        <h5><asp:Label ID="lblName" runat="server" /></h5>
        <p><strong>Department:</strong> <asp:Label ID="lblDept" runat="server" /></p>
        <p><strong>Email:</strong> <asp:Label ID="lblEmail" runat="server" /></p>
        <p><strong>Phone:</strong> <asp:Label ID="lblPhone" runat="server" /></p>
        <p><strong>Date of Joining:</strong> <asp:Label ID="lblDOJ" runat="server" /></p>
        <p><strong>Address:</strong> <asp:Label ID="lblAddress" runat="server" /></p>
    </div>

    <!-- Register Form -->
    <asp:Panel ID="pnlRegister" runat="server" CssClass="card shadow-sm p-4 d-none">
        <h4 class="mb-3">Register New Employee</h4>

        <div class="text-center mb-3">
            <asp:Image ID="imgPreview" runat="server" CssClass="rounded-circle mb-2"
                Width="120px" Height="120px" ImageUrl="https://via.placeholder.com/120" />
            <asp:FileUpload ID="fuProfilePic" runat="server" CssClass="form-control form-control-sm mt-2 w-50 mx-auto" />
        </div>

        <div class="row g-3">
            <div class="col-md-6">
                <label class="form-label">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Employee ID</label>
                <asp:TextBox ID="txtEmpId" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Phone</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-6">
                <label class="form-label">Department</label>
                <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Select Department" Value="" Disabled="True" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="IT" />
                    <asp:ListItem Text="HR" />
                    <asp:ListItem Text="Medical" />
                    <asp:ListItem Text="Finance" />
                </asp:DropDownList>
            </div>
            <div class="col-md-6">
                <label class="form-label">Date of Joining</label>
                <asp:TextBox ID="txtDOJ" runat="server" CssClass="form-control" TextMode="Date" />
            </div>
            <div class="col-12">
                <label class="form-label">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" />
            </div>
        </div>

        <div class="mt-4 text-end">
            <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-register px-4 me-2" Text="Register" />
            <asp:Button ID="btnClear" runat="server" CssClass="btn btn-secondary px-4" Text="Clear" CausesValidation="false" />
        </div>
    </asp:Panel>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        // Toggle Register Form
        document.getElementById("<%= lnkOpenRegister.ClientID %>").addEventListener("click", function (e) {
            e.preventDefault(); 
            document.getElementById("<%= pnlRegister.ClientID %>").classList.toggle("d-none");
        });
    </script>
</asp:Content>
