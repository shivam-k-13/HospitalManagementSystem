<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/role-dashboard.css">
</head>
<body>

<div class="hms-role-page">

    <aside class="hms-role-sidebar">
        <div class="hms-role-logo">
            <h1>HMS</h1>
            <p>Patient Portal</p>
        </div>

        <p class="hms-role-menu-title">Patient Menu</p>

        <ul class="hms-role-nav">
            <li>
                <a class="active" href="${pageContext.request.contextPath}/patient/dashboard">Dashboard</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/patient/appointments">Appointments</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/patient/treatments">Treatments</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/patient/bills">Bills</a>
            </li>
        </ul>
    </aside>

    <main class="hms-role-main">

        <header class="hms-role-topbar">
            <h2>Patient Dashboard</h2>

            <div class="hms-role-user-area">
                <span class="hms-role-badge">PATIENT</span>
                <a class="hms-role-logout" href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </header>

        <section class="hms-role-content">

            <div class="hms-role-heading">
                <h1>Welcome, Patient</h1>
                <p>View appointments, treatment progress, billing details and hospital records.</p>
            </div>

            <div class="hms-role-stats">

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-blue">AP</div>
                    <h4>Appointments</h4>
                    <h2>View</h2>
                    <span>Check appointment schedule</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-green">TR</div>
                    <h4>Treatments</h4>
                    <h2>View</h2>
                    <span>Track treatment progress</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-orange">BL</div>
                    <h4>Bills</h4>
                    <h2>View</h2>
                    <span>Check payment status</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-purple">OK</div>
                    <h4>Portal Status</h4>
                    <h2>Live</h2>
                    <span>Patient portal is active</span>
                </div>

            </div>

            <div class="hms-role-grid">

                <div class="hms-role-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-role-actions">
                        <a class="hms-role-action" href="${pageContext.request.contextPath}/patient/appointments">
                            View Appointments
                        </a>

                        <a class="hms-role-action" href="${pageContext.request.contextPath}/patient/treatments">
                            View Treatments
                        </a>

                        <a class="hms-role-action" href="${pageContext.request.contextPath}/patient/bills">
                            View Bills
                        </a>

                        <a class="hms-role-action" href="${pageContext.request.contextPath}/patient/dashboard">
                            Refresh Dashboard
                        </a>
                    </div>
                </div>

                <div class="hms-role-panel">
                    <h3>Patient Summary</h3>

                    <ul class="hms-role-list">
                        <li>Patient dashboard loaded successfully.</li>
                        <li>Appointment view is connected.</li>
                        <li>Treatment progress view is connected.</li>
                        <li>Billing view is connected.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>