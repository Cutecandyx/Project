<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="encounter.aspx.cs" Inherits="Project.Page.encounter" MasterPageFile="~/Page/navigation.master" %>

<asp:Content ID="body" ContentPlaceHolderID="Head" runat="server">
<style>
/* Body and global */
body {
    background-color: #f5f5f5;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    padding: 0;
}

/* Container */
.content {
    margin-left: 220px;
    padding: 2rem;
    min-height: 1vh;
    display: flex;
    justify-content: center;
    overflow:hidden;
}
@media(max-width:767.98px) {
    .content {
        margin-left: 0;
        padding: 1rem;
    }
}

/* Form Card */
.form-wrapper {
    width: 100%;
    max-width: 1000px;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    overflow: hidden;
    padding-bottom: 20px;
    margin-top: 20px;
}

/* Header */
.header {
    background-color: #6A5ACD;
    color: #fff;
    padding: 25px 20px;
    text-align: center;
}
.header h1 {
    margin: 0;
    font-size: 1.8rem;
}
.header p {
    margin: 5px 0 0 0;
    font-size: 1rem;
}

/* Steps */
.step {
    display: none;
    padding: 25px 30px;
}
.step.active {
    display: block;
}
.form-header {
    margin-bottom: 20px; 
}
.form-header h4 { 
    color: #6A5ACD; 
    font-weight: 600;
    margin-bottom: 15px;
}

/* Inputs */
.form-control, .form-select, .form-check {
    margin-bottom: 18px;
}
textarea.form-control {
    resize: none;
}
label.form-label {
    font-weight: 500;
}

/* Buttons & navigation */
.form-actions {
    display: flex;
    justify-content: space-between;
    padding: 15px 30px;
    border-top: 1px solid #e5e7eb;
}
.btn { 
    border-radius: 8px;
    padding: 8px 25px;
    min-width: 120px; 
}
@media(max-width:575.98px) {
    .form-actions { flex-direction: column; gap: 10px; }
    .btn { width: 100%; }
}

/* Toggle buttons */
.form-toggle {
    display: flex;
    gap: 10px;
    justify-content: center;
    margin-bottom: 20px;
}
.form-toggle .btn {
    flex: 1; 
    background-color: #6A5ACD; /* Main color */
}
.form-toggle .btn:hover {
    background-color: #5b4ce0; /* Slightly darker on hover */
}
.form-toggle .btn.active {
    background-color: #4f3dcf; /* Darker for active */
}

/* Radio & Checkbox */
.form-check-label { 
    margin-left: 5px;
}
</style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="Maincontent" runat="server">
<div style="width: 100%; max-width: 1000px;">

    <!-- Toggle Forms -->
    <div class="form-toggle">
        <asp:LinkButton ID="lnkHealthCheck" runat="server" CssClass="btn btn-primary">Health Check Form</asp:LinkButton>
        <asp:LinkButton ID="lnkMentalCheck" runat="server" CssClass="btn btn-secondary">Mental Health Form</asp:LinkButton>
    </div>

    <!-- Health Check Form -->
    <asp:Panel ID="pnlHealth" runat="server" CssClass="form-wrapper">
        <div class="header">
            <h1>Health Check Form</h1>
            <p>Daily Health Monitoring & Symptoms</p>
        </div>
        <asp:Panel ID="healthForm" runat="server">

            <!-- Step 1: Personal Information -->
            <div class="step active">
                <div class="form-header"><h4>Personal Information</h4></div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="First Name *"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="Last Name *"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <asp:TextBox ID="txtIDNumber" runat="server" CssClass="form-control" placeholder="ID Number *"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Step 2: Health Metrics -->
            <div class="step">
                <div class="form-header"><h4>Health Metrics</h4></div>
                <div class="row g-3">
                    <div class="col-md-4">
                        <asp:TextBox ID="txtTemperature" runat="server" CssClass="form-control" placeholder="Temperature (°C)" TextMode="Number" Step="0.1"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Blood Group" Value="" Selected="True" Disabled="True"></asp:ListItem>
                            <asp:ListItem>A+</asp:ListItem><asp:ListItem>A-</asp:ListItem>
                            <asp:ListItem>B+</asp:ListItem><asp:ListItem>B-</asp:ListItem>
                            <asp:ListItem>AB+</asp:ListItem><asp:ListItem>AB-</asp:ListItem>
                            <asp:ListItem>O+</asp:ListItem><asp:ListItem>O-</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-4">
                        <asp:TextBox ID="txtHeight" runat="server" CssClass="form-control" placeholder="Height (cm)" TextMode="Number" Step="0.1"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <asp:TextBox ID="txtWeight" runat="server" CssClass="form-control" placeholder="Weight (kg)" TextMode="Number" Step="0.1"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <asp:TextBox ID="txtBloodPressure" runat="server" CssClass="form-control" placeholder="Blood Pressure"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <asp:TextBox ID="txtHeartRate" runat="server" CssClass="form-control" placeholder="Heart Rate (BPM)" TextMode="Number"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Step 3: Symptoms -->
            <div class="step">
                <div class="form-header"><h4>Symptoms Assessment</h4></div>
                <asp:CheckBox ID="chkFever" runat="server" CssClass="form-check-input" Text="Fever" />
                <asp:CheckBox ID="chkCough" runat="server" CssClass="form-check-input" Text="Cough" />
                <asp:TextBox ID="txtOtherSymptoms" runat="server" CssClass="form-control mt-2" TextMode="MultiLine" Rows="3" placeholder="Additional symptoms..."></asp:TextBox>
            </div>

            <!-- Step 4: Exposure -->
            <div class="step">
                <div class="form-header"><h4>Exposure & Contact History</h4></div>
                <asp:Label ID="lblContact" runat="server" Text="Have you been in close contact with anyone diagnosed?"></asp:Label>
                <asp:RadioButtonList ID="rblContact" runat="server" RepeatDirection="Vertical" CssClass="form-check">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                </asp:RadioButtonList>
                <asp:TextBox ID="txtContactDetails" runat="server" CssClass="form-control mt-2" TextMode="MultiLine" placeholder="If yes, provide details..."></asp:TextBox>
            </div>

            <!-- Step 5: Status -->
            <div class="step">
                <div class="form-header"><h4>Current Status</h4></div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <asp:DropDownList ID="ddlIsolation" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Isolation Status" Value="" Selected="True"></asp:ListItem>
                            <asp:ListItem>None</asp:ListItem>
                            <asp:ListItem>Self-Isolation</asp:ListItem>
                            <asp:ListItem>Hospitalized</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <asp:TextBox ID="txtReportDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Navigation -->
            <div class="form-actions">
                <asp:Button ID="prevBtnHealth" runat="server" Text="Previous" CssClass="btn btn-secondary" OnClientClick="return false;" />
                <asp:Button ID="nextBtnHealth" runat="server" Text="Next" CssClass="btn btn-primary" OnClientClick="return false;" />
            </div>
        </asp:Panel>
    </asp:Panel>

    <!-- Mental Health Form -->
    <asp:Panel ID="pnlMental" runat="server" CssClass="form-wrapper d-none">
        <div class="header">
            <h1>Mental Health Form</h1>
            <p>Stress & Well-being Assessment</p>
        </div>
        <asp:Panel ID="mentalForm" runat="server">
               <!-- Step 1: Questions 1-5 -->
        <div class="step active">
            <!-- Q1 -->
            <div class="mb-3">
                <asp:Label ID="lblQ1" runat="server" Text="1. Do you often feel stressed at work?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ1" runat="server" CssClass="form-check" RepeatDirection="Vertical" RequiredFieldValidator="true">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q2 -->
            <div class="mb-3">
                <asp:Label ID="lblQ2" runat="server" Text="2. Do you experience difficulty sleeping due to stress or anxiety?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ2" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q3 -->
            <div class="mb-3">
                <asp:Label ID="lblQ3" runat="server" Text="3. Do you often feel tired or low in energy?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ3" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q4 -->
            <div class="mb-3">
                <asp:Label ID="lblQ4" runat="server" Text="4. Do you find it hard to concentrate on your work?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ4" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q5 -->
            <div class="mb-3">
                <asp:Label ID="lblQ5" runat="server" Text="5. Do you feel supported by your colleagues and management?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ5" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>
        </div>

        <!-- Step 2: Questions 6-10 -->
        <div class="step">
            <!-- Q6 -->
            <div class="mb-3">
                <asp:Label ID="lblQ6" runat="server" Text="6. Do you feel anxious about deadlines or workload?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ6" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q7 -->
            <div class="mb-3">
                <asp:Label ID="lblQ7" runat="server" Text="7. Do you take regular breaks to relax during work hours?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ7" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q8 -->
            <div class="mb-3">
                <asp:Label ID="lblQ8" runat="server" Text="8. Do you feel motivated and engaged in your work?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ8" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q9 -->
            <div class="mb-3">
                <asp:Label ID="lblQ9" runat="server" Text="9. Do you feel you have a healthy work-life balance?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ9" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>

            <!-- Q10 -->
            <div class="mb-3">
                <asp:Label ID="lblQ10" runat="server" Text="10. Would you like access to counseling or mental health resources?" CssClass="form-label"></asp:Label>
                <asp:RadioButtonList ID="rblQ10" runat="server" CssClass="form-check" RepeatDirection="Vertical">
                    <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                    <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    <asp:ListItem Text="Sometimes" Value="Sometimes"></asp:ListItem>
                </asp:RadioButtonList>
            </div>
        </div>

        <!-- Step 3: Declaration -->
        <div class="step">
            <div class="form-header"><h4>Declaration</h4></div>
            <asp:CheckBox ID="chkDeclaration" runat="server" Text="I declare the above information is true." CssClass="form-check-input" RequiredFieldValidator="true" />
        </div>

        <!-- Navigation -->
        <div class="form-actions">
            <asp:Button ID="btnPrevMental" runat="server" Text="Previous" CssClass="btn btn-secondary" OnClientClick="return false;" />
            <asp:Button ID="btnNextMental" runat="server" Text="Next" CssClass="btn btn-primary" OnClientClick="return false;" />
        </div>
        </asp:Panel>
    </asp:Panel>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const pnlHealth = document.getElementById("<%= pnlHealth.ClientID %>");
    const pnlMental = document.getElementById("<%= pnlMental.ClientID %>");
    document.getElementById("<%= lnkHealthCheck.ClientID %>").addEventListener("click", e => { e.preventDefault(); pnlHealth.classList.remove("d-none"); pnlMental.classList.add("d-none"); });
    document.getElementById("<%= lnkMentalCheck.ClientID %>").addEventListener("click", e => { e.preventDefault(); pnlHealth.classList.add("d-none"); pnlMental.classList.remove("d-none"); });

    function setupMultiStep(formPanel, nextBtnId, prevBtnId) {
        let currentStep = 0;
        const steps = formPanel.querySelectorAll(".step");
        const nextBtn = document.getElementById(nextBtnId);
        const prevBtn = document.getElementById(prevBtnId);
        function showStep(n) {
            steps.forEach((step, i) => step.classList.toggle("active", i === n));
            prevBtn.style.display = n === 0 ? "none" : "inline-block";
            nextBtn.textContent = n === steps.length - 1 ? "Submit" : "Next";
        }
        nextBtn.addEventListener("click", () => { if (currentStep < steps.length - 1) { currentStep++; showStep(currentStep); } else { alert("Form submitted successfully!"); } });
        prevBtn.addEventListener("click", () => { if (currentStep > 0) { currentStep--; showStep(currentStep); } });
        showStep(currentStep);
    }
    setupMultiStep(pnlHealth, "<%= nextBtnHealth.ClientID %>", "<%= prevBtnHealth.ClientID %>");
    setupMultiStep(pnlMental, "<%= btnNextMental.ClientID %>", "<%= btnPrevMental.ClientID %>");


    const reportDate = document.getElementById("<%= txtReportDate.ClientID %>");
    if (reportDate) reportDate.value = new Date().toISOString().split("T")[0];
</script>
</asp:Content>
