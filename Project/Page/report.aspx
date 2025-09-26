<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="report.aspx.cs" Inherits="Project.Page.report" MasterPageFile="~/Page/navigation.master" %>
<asp:Content ID="body" ContentPlaceHolderID="Head" runat="server">
      <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    
    <style>
        :root {
            --primary-color: #0d6efd;
            --secondary-color: #6c757d;
            --success-color: #198754;
            --warning-color: #ffc107;
            --danger-color: #dc3545;
            --info-color: #0dcaf0;
            --gradient-bg: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin-left:224px;
        }

        .header-banner {
            background:#6A5ACD;
            color: white;
            padding: 3rem 0;
            margin-bottom: 2rem;
            border-radius: 0 0 1rem 1rem;
        }

        .header-banner h1 {
            font-weight: 700;
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }

        .header-banner p {
            font-size: 1.1rem;
            opacity: 0.9;
            margin-bottom: 0;
        }

        .search-container {
            position: relative;
            margin-bottom: 2rem;
        }

        .search-input {
            padding-left: 3rem;
            border: 2px solid #e9ecef;
            border-radius: 0.5rem;
            transition: all 0.3s ease;
            font-size: 1rem;
            height: 3rem;
        }

        .search-input:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.25);
        }

        .search-icon {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
            z-index: 10;
        }

        .stats-card {
            background: white;
            border-radius: 1rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            transition: all 0.3s ease;
            border: none;
            overflow: hidden;
        }

        .stats-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
        }

        .stats-icon {
            width: 4rem;
            height: 4rem;
            border-radius: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: white;
        }

        .stats-icon.total-bg { background-color: var(--primary-color); }
        .stats-icon.healthy-bg { background-color: var(--success-color); }
        .stats-icon.monitoring-bg { background-color: var(--warning-color); }
        .stats-icon.critical-bg { background-color: var(--danger-color); }

        .stats-value {
            font-size: 2rem;
            font-weight: 700;
            color: #212529;
            margin: 0;
        }

        .stats-label {
            color: #6c757d;
            font-size: 0.9rem;
            margin: 0;
        }

        .report-card {
            background: white;
            border-radius: 1rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            transition: all 0.3s ease;
            border: none;
            overflow: hidden;
            margin-bottom: 1.5rem;
        }

        .report-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 0.5rem 1.5rem rgba(0, 0, 0, 0.15);
        }

        .employee-avatar {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border: 3px solid #e9ecef;
        }

        .employee-name {
            font-size: 1.25rem;
            font-weight: 600;
            color: #212529;
            margin-bottom: 0.25rem;
        }

        .employee-id {
            color: var(--primary-color);
            font-weight: 600;
            font-size: 0.9rem;
        }

        .department-badge {
            background-color: #e7f1ff;
            color: var(--primary-color);
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .section-title {
            font-size: 1rem;
            font-weight: 600;
            color: #212529;
            margin-bottom: 0.75rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #f8f9fa;
        }

        .info-item {
            background-color: #f8f9fa;
            padding: 0.75rem;
            border-radius: 0.5rem;
            margin-bottom: 0.5rem;
        }

        .info-label {
            font-weight: 600;
            color: #6c757d;
            font-size: 0.85rem;
            margin-bottom: 0.25rem;
        }

        .info-value {
            color: #212529;
            font-weight: 500;
            font-size: 0.95rem;
        }

        .symptoms-box {
            background-color: #f8f9fa;
            padding: 1rem;
            border-radius: 0.5rem;
            border-left: 4px solid var(--primary-color);
            font-style: italic;
            color: #6c757d;
        }

        .status-normal { color: var(--success-color); font-weight: 600; }
        .status-monitor { color: var(--warning-color); font-weight: 600; }
        .status-critical { color: var(--danger-color); font-weight: 600; }

        .btn-custom {
            border-radius: 0.5rem;
            font-weight: 500;
            padding: 0.5rem 1rem;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            transform: translateY(-1px);
        }

        .no-results {
            text-align: center;
            padding: 4rem 2rem;
            background: white;
            border-radius: 1rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
        }

        .no-results-icon {
            font-size: 4rem;
            color: #dee2e6;
            margin-bottom: 1rem;
        }

        .loading-spinner {
            display: none;
            text-align: center;
            padding: 2rem;
        }

        @media (max-width: 768px) {
            .header-banner {
                padding: 2rem 0;
                text-align: center;
            }

            .header-banner h1 {
                font-size: 2rem;
            }

            .stats-card {
                margin-bottom: 1rem;
            }

            .employee-avatar {
                width: 60px;
                height: 60px;
            }

            .employee-name {
                font-size: 1.1rem;
            }
        }

        .fade-in {
            animation: fadeIn 0.5s ease-in;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
    </asp:content>
    <asp:Content ID="Content1" ContentPlaceHolderID="Maincontent" runat="server">
            <!-- Header Banner -->
<asp:Panel ID="pnlHeaderBanner" runat="server" CssClass="header-banner">
    <div class="container">
        <div class="row">
            <div class="col-12">
                <!-- Title -->
                <h1>
                    <i class="bi bi-hospital"></i>
                    <asp:Label ID="lblDashboardTitle" runat="server" Text="Health Reports Dashboard"></asp:Label>
                </h1>
                <!-- Subtitle -->
                <p>
                    <asp:Label ID="lblDashboardSubtitle" runat="server" 
                               Text="Employee health monitoring and assessment system"></asp:Label>
                </p>
            </div>
        </div>
    </div>
</asp:Panel>


     <asp:Panel ID="pnlSearchControls" runat="server" CssClass="container">
    <!-- Search and Controls -->
    <div class="row mb-4">
        <div class="col-12">
            <!-- Search -->
            <div class="search-container">
                <i class="bi bi-search search-icon"></i>
<asp:TextBox
    ID="txtSearch"
    runat="server"
    CssClass="form-control search-input"
    placeholder="Search by name, employee ID, or department..."
    AutoPostBack="true">
</asp:TextBox>

            </div>

            <!-- Controls -->
            <div class="d-flex gap-2 flex-wrap">
                <!-- Filter Button -->
                <asp:Button 
                    ID="btnFilter" 
                    runat="server" 
                    Text=" Filter" 
                    CssClass="btn btn-outline-primary btn-custom" 
                    OnClientClick="showFilterModal(); return false;" />

                <!-- Download Button -->
                <asp:Button 
                    ID="btnDownloadCSV" 
                    runat="server" 
                    Text=" Download All CSV" 
                    CssClass="btn btn-primary btn-custom" 
                    OnClientClick="downloadAllCSV(); return false;" />

                <!-- Refresh Button -->
            <asp:Button
                  ID="btnRefresh"
                  runat="server"
                  Text="Refresh"
                  UseSubmitBehavior="true" />

            </div>
        </div>
    </div>
</asp:Panel>


            <asp:Panel ID="pnlStatsCards" runat="server" CssClass="row mb-4">

    <!-- Total Employees -->
    <div class="col-lg-3 col-md-6 mb-3">
        <div class="card stats-card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="stats-icon total-bg">
                        <i class="bi bi-people"></i>
                    </div>
                    <div class="ms-3">
                        <asp:Label ID="lblTotalEmployees" runat="server" CssClass="stats-value"></asp:Label>
                        <p class="stats-label">Total Employees</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Healthy -->
    <div class="col-lg-3 col-md-6 mb-3">
        <div class="card stats-card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="stats-icon healthy-bg">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div class="ms-3">
                        <asp:Label ID="lblHealthyEmployees" runat="server" CssClass="stats-value"></asp:Label>
                        <p class="stats-label">Healthy</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Monitoring -->
    <div class="col-lg-3 col-md-6 mb-3">
        <div class="card stats-card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="stats-icon monitoring-bg">
                        <i class="bi bi-eye"></i>
                    </div>
                    <div class="ms-3">
                        <asp:Label ID="lblMonitoringEmployees" runat="server" CssClass="stats-value"></asp:Label>
                        <p class="stats-label">Monitoring</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Critical -->
    <div class="col-lg-3 col-md-6 mb-3">
        <div class="card stats-card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="stats-icon critical-bg">
                        <i class="bi bi-exclamation-triangle"></i>
                    </div>
                    <div class="ms-3">
                        <asp:Label ID="lblCriticalEmployees" runat="server" CssClass="stats-value"></asp:Label>
                        <p class="stats-label">Critical</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Panel>

        <!-- Loading Spinner -->
<asp:Panel ID="pnlLoadingSpinner" runat="server" CssClass="loading-spinner" ClientIDMode="Static" Visible="false">
    <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">Loading...</span>
    </div>
    <p class="mt-2">Loading reports...</p>
</asp:Panel>

        <!-- Reports Container -->
<asp:Panel ID="reportsContainer" runat="server" CssClass="row" ClientIDMode="Static">
    <!-- Reports will be dynamically generated here via JS -->
</asp:Panel>

        <!-- No Results -->
<asp:Panel ID="pnlNoResults" runat="server" CssClass="no-results" ClientIDMode="Static" Visible="false">
    <i class="bi bi-search no-results-icon"></i>
    <h3>No results found</h3>
    <p class="text-muted">Try adjusting your search criteria or filters</p>
    <asp:Button 
        ID="btnClearSearch" 
        runat="server" 
        Text="Clear Search" 
        CssClass="btn btn-primary mt-3" 
        OnClientClick="clearSearch(); return false;" />
</asp:Panel>


      <!-- Filter Modal -->
<asp:Panel ID="pnlFilterModal" runat="server" CssClass="modal fade" ClientIDMode="Static" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Filter Reports</h5>
                <asp:Button ID="btnCloseModal" runat="server" CssClass="btn-close" OnClientClick="$('#filterModal').modal('hide'); return false;" />
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <asp:Label ID="lblDepartment" runat="server" CssClass="form-label" Text="Department"></asp:Label>
                    <asp:DropDownList ID="ddlDepartmentFilter" runat="server" CssClass="form-select" ClientIDMode="Static">
                        <asp:ListItem Text="All Departments" Value="" />
                        <asp:ListItem Text="Cardiology" Value="Cardiology" />
                        <asp:ListItem Text="Emergency Medicine" Value="Emergency Medicine" />
                        <asp:ListItem Text="Pediatrics" Value="Pediatrics" />
                        <asp:ListItem Text="Radiology" Value="Radiology" />
                    </asp:DropDownList>
                </div>
                <div class="mb-3">
                    <asp:Label ID="lblIsolation" runat="server" CssClass="form-label" Text="Isolation Status"></asp:Label>
                    <asp:DropDownList ID="ddlIsolationFilter" runat="server" CssClass="form-select" ClientIDMode="Static">
                        <asp:ListItem Text="All Statuses" Value="" />
                        <asp:ListItem Text="Not Required" Value="Not Required" />
                        <asp:ListItem Text="Monitor" Value="Monitor" />
                        <asp:ListItem Text="Immediate Isolation" Value="Immediate" />
                    </asp:DropDownList>
                </div>
                <div class="mb-3">
                    <asp:Label ID="lblBloodGroup" runat="server" CssClass="form-label" Text="Blood Group"></asp:Label>
                    <asp:DropDownList ID="ddlBloodGroupFilter" runat="server" CssClass="form-select" ClientIDMode="Static">
                        <asp:ListItem Text="All Blood Groups" Value="" />
                        <asp:ListItem Text="O+" Value="O+" />
                        <asp:ListItem Text="O-" Value="O-" />
                        <asp:ListItem Text="A+" Value="A+" />
                        <asp:ListItem Text="A-" Value="A-" />
                        <asp:ListItem Text="B+" Value="B+" />
                        <asp:ListItem Text="B-" Value="B-" />
                        <asp:ListItem Text="AB+" Value="AB+" />
                        <asp:ListItem Text="AB-" Value="AB-" />
                    </asp:DropDownList>
                </div>
            </div>
            <div class="modal-footer">
                <asp:Button ID="btnClearFilters" runat="server" Text="Clear All" CssClass="btn btn-secondary" OnClientClick="clearFilters(); return false;" />
                <asp:Button ID="btnApplyFilters" runat="server" Text="Apply Filters" CssClass="btn btn-primary" OnClientClick="applyFilters(); return false;" />
            </div>
        </div>
    </div>
</asp:Panel>
<script type="text/javascript">
    // Reference to DOM elements
    const txtSearch = document.getElementById('<%= txtSearch.ClientID %>');
    const pnlLoadingSpinner = document.getElementById('<%= pnlLoadingSpinner.ClientID %>');
    const reportsContainer = document.getElementById('<%= reportsContainer.ClientID %>');
    const pnlNoResults = document.getElementById('<%= pnlNoResults.ClientID %>');
    const ddlDepartmentFilter = document.getElementById('<%= ddlDepartmentFilter.ClientID %>');
    const ddlIsolationFilter = document.getElementById('<%= ddlIsolationFilter.ClientID %>');
    const ddlBloodGroupFilter = document.getElementById('<%= ddlBloodGroupFilter.ClientID %>');

    // Mock data (replace with actual data from server-side)
    const employeeReports = [
        { Name: "John Doe", ID: "EMP001", Department: "Cardiology", Isolation: "Not Required", BloodGroup: "O+" },
        { Name: "Jane Smith", ID: "EMP002", Department: "Pediatrics", Isolation: "Monitor", BloodGroup: "A+" },
        { Name: "Alice Johnson", ID: "EMP003", Department: "Radiology", Isolation: "Immediate", BloodGroup: "B-" }
    ];

    // Function to render reports
    function renderReports(filteredReports) {
        reportsContainer.innerHTML = "";
        if (filteredReports.length === 0) {
            pnlNoResults.style.display = "block";
            return;
        }
        pnlNoResults.style.display = "none";
        filteredReports.forEach(emp => {
            const card = document.createElement("div");
            card.className = "col-lg-4 col-md-6 mb-3 fade-in";
            card.innerHTML = `
                <div class="card report-card p-3">
                    <div class="d-flex align-items-center">
                        <img src="https://via.placeholder.com/80" class="employee-avatar" alt="${emp.Name}">
                        <div class="ms-3">
                            <p class="employee-name">${emp.Name}</p>
                            <p class="employee-id">${emp.ID}</p>
                            <span class="department-badge">${emp.Department}</span>
                        </div>
                    </div>
                    <div class="mt-3">
                        <p>Isolation Status: <span class="status-${emp.Isolation === 'Immediate' ? 'critical' : emp.Isolation === 'Monitor' ? 'monitor' : 'normal'}">${emp.Isolation}</span></p>
                        <p>Blood Group: ${emp.BloodGroup}</p>
                    </div>
                </div>
            `;
            reportsContainer.appendChild(card);
        });
    }

    // Search function
    function searchReports() {
        pnlLoadingSpinner.style.display = "block";
        setTimeout(() => {
            const query = txtSearch.value.toLowerCase();
            const filtered = employeeReports.filter(emp => 
                emp.Name.toLowerCase().includes(query) ||
                emp.ID.toLowerCase().includes(query) ||
                emp.Department.toLowerCase().includes(query)
            );
            renderReports(filtered);
            pnlLoadingSpinner.style.display = "none";
        }, 300);
    }

    // Clear search
    function clearSearch() {
        txtSearch.value = "";
        renderReports(employeeReports);
    }

    // Apply filters
    function applyFilters() {
        pnlLoadingSpinner.style.display = "block";
        setTimeout(() => {
            const dept = ddlDepartmentFilter.value;
            const isolation = ddlIsolationFilter.value;
            const blood = ddlBloodGroupFilter.value;

            const filtered = employeeReports.filter(emp => 
                (dept === "" || emp.Department === dept) &&
                (isolation === "" || emp.Isolation === isolation) &&
                (blood === "" || emp.BloodGroup === blood)
            );
            renderReports(filtered);
            pnlLoadingSpinner.style.display = "none";
            $('#<%= pnlFilterModal.ClientID %>').modal('hide');
        }, 300);
    }

    // Clear filters
    function clearFilters() {
        ddlDepartmentFilter.value = "";
        ddlIsolationFilter.value = "";
        ddlBloodGroupFilter.value = "";
        renderReports(employeeReports);
    }

    // Show filter modal
    function showFilterModal() {
        $('#<%= pnlFilterModal.ClientID %>').modal('show');
    }

    // Initial render
    document.addEventListener("DOMContentLoaded", () => {
        renderReports(employeeReports);
    });

    // Search event binding
    txtSearch.addEventListener("input", searchReports);
</script>

    </asp:Content>
    
