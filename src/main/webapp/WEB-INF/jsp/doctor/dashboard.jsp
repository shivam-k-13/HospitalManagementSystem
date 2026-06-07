<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/role-dashboard.css">
</head>
<body>

<div class="hms-role-page">

    <aside class="hms-role-sidebar">
        <div class="hms-role-logo">
            <h1>HMS</h1>
            <p>Doctor Portal</p>
        </div>

        <p class="hms-role-menu-title">Doctor Menu</p>

        <ul class="hms-role-nav">
            <li>
                <a class="active" href="${pageContext.request.contextPath}/doctor/dashboard">Dashboard</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/doctor/appointments">Appointments</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/doctor/patients">Patients</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/doctor/treatments">Treatments</a>
            </li>
        </ul>
    </aside>

    <main class="hms-role-main">

        <header class="hms-role-topbar">
            <h2>Doctor Dashboard</h2>

            <div class="hms-role-user-area">
                <span class="hms-role-badge">DOCTOR</span>
                <a class="hms-role-logout" href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </header>

        <section class="hms-role-content">

            <div class="hms-role-heading">
                <h1>Welcome, Doctor</h1>
                <p>View appointments, patient records, treatment progress and daily work details.</p>
            </div>

            <div class="hms-role-stats">

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-blue">AP</div>
                    <h4>Appointments</h4>
                    <h2>View</h2>
                    <span>Check appointment schedule</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-green">PT</div>
                    <h4>Patients</h4>
                    <h2>View</h2>
                    <span>View patient records</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-orange">TR</div>
                    <h4>Treatments</h4>
                    <h2>View</h2>
                    <span>Review treatment progress</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-purple">OK</div>
                    <h4>Portal Status</h4>
                    <h2>Live</h2>
                    <span>Doctor portal is active</span>
                </div>

            </div>

            <div class="hms-role-grid">

                <div class="hms-role-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-role-actions">
                        <a class="hms-role-action" href="${pageContext.request.contextPath}/doctor/appointments">
                            View Appointments
                        </a>

                        <a class="hms-role-action" href="${pageContext.request.contextPath}/doctor/patients">
                            View Patients
                        </a>

                        <a class="hms-role-action" href="${pageContext.request.contextPath}/doctor/treatments">
                            View Treatments
                        </a>

                        <a class="hms-role-action" href="${pageContext.request.contextPath}/doctor/dashboard">
                            Refresh Dashboard
                        </a>
                    </div>
                </div>

                <div class="hms-role-panel">
                    <h3>Doctor Work Summary</h3>

                    <ul class="hms-role-list">
                        <li>Doctor dashboard loaded successfully.</li>
                        <li>Appointment view is connected.</li>
                        <li>Patient record view is connected.</li>
                        <li>Treatment progress view is connected.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>