<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Project.Page.index" MasterPageFile="~/Page/navigation.master"%>
<asp:Content ID="body" ContentPlaceHolderID="Head" runat="server">
    <style>
/* Content */
.content {
    margin-left: 100px;          /* leaves space for sidebar */
    padding: 1rem;
    min-height: 5vh;
    display: flex;
    flex-direction: column;
    align-items: center;         /* centers horizontally */
    justify-content: center;     /* centers vertically */
    text-align: center;          /* center text inside */
    box-sizing: border-box;
    overflow: hidden;            /* avoid unnecessary scroll */
}

/* Header */
.content .header {
    margin-bottom: 2rem;
}

 /* centers cards */
        .stats-cards {
            display: flex;
            gap: 1.5rem;
            flex-wrap: wrap;
            justify-content: center;
        }
      /* keep content inside card aligned */
.card-stats {
    flex: 1 1 220px;
    min-width: 220px;
    max-width: 280px;
    padding: 1.5rem;
    border-radius: 12px;
    background-color: #ffffff;
    color: #184e46;
    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.05);
    text-align: left;          
}

.card-stats h6 {
    font-weight: 600;
    color: #276749;
    margin-bottom: 0.5rem;
}

.card-stats .value {
    font-size: 2.5rem;
    font-weight: 700;
    color: #1d4044;
}

.card-stats .trend {
    margin-top: 0.5rem;
    font-size: 0.9rem;
    color: #38a169;
}

.card-stats .trend.down {
    color: #e53e3e;
}

/* Mobile styles */
@media (max-width: 767.98px) {
    .content {
        margin-left: 0;
        padding: 1rem;
    }
    /* 2 cards per row */
    .stats-cards {
        display: grid;
        grid-template-columns: repeat(2, 1fr); 
        gap: 1rem;
    }

    .stats-cards .card {
        width: 100%;
    }
}



    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="Maincontent" runat="server">
    <main class="content">
    <div class="header">
        <div>
            <h3>Welcome Back</h3>
            <p class="text-muted">Here's what’s happening with your employees today</p>
        </div>
    </div>

    <!-- Statistic cards -->
    <div class="stats-cards">
        <!-- Total Employees -->
        <div class="card-stats">
            <h6>Total Employees</h6>
            <asp:Label ID="lblTotalEmployees" runat="server" CssClass="value" Text="0"></asp:Label>
            <div class="trend">
                <asp:Label ID="lblEmpTrend" runat="server" Text="+5%"></asp:Label>
                <small class="text-muted"> since last week</small>
            </div>
        </div>

        <!-- Encounters Logged -->
        <div class="card-stats">
            <h6>Encounters Logged</h6>
            <asp:Label ID="lblEncounters" runat="server" CssClass="value" Text="0"></asp:Label>
            <div class="trend">
                <asp:Label ID="lblEncTrend" runat="server" Text="+8%"></asp:Label>
                <small class="text-muted"> this month</small>
            </div>
        </div>

        <!-- Schedules This Week -->
        <div class="card-stats">
            <h6>Schedules This Week</h6>
            <asp:Label ID="lblSchedules" runat="server" CssClass="value" Text="0"></asp:Label>
            <div class="trend down">
                <asp:Label ID="lblSchTrend" runat="server" Text="-3%"></asp:Label>
                <small class="text-muted"> compared to last week</small>
            </div>
        </div>

        <!-- Total Reports -->
        <div class="card-stats">
            <h6>Total Reports</h6>
            <asp:Label ID="lblReports" runat="server" CssClass="value" Text="0"></asp:Label>
            <div class="trend">
                <asp:Label ID="lblRepTrend" runat="server" Text="+12%"></asp:Label>
                <small class="text-muted"> since yesterday</small>
            </div>
        </div>
    </div>
</main>
    <script>

    </script>

         
</asp:Content>


