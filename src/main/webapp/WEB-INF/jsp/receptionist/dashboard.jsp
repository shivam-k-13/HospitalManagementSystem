<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Receptionist Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    ${pageContext.request.contextPath}/css/role-dashboard.css
</head>
<body>

<div class="hms-role-page">

    <aside class="hms-role-sidebar">
        <div class="hms-role-logo">
            <h1>HMS</h1>
            <p>Receptionist Portal</p>
        </div>

        <p class="hms-role-menu-title">Reception Menu</p>

        <ul class="hms-role-nav">
            <li>
                ${pageContext.request.contextPath}/receptionist/dashboardDashboard</a>
            </li>

            <li>
                ${pageContext.request.contextPath}/receptionist/doctorsDoctors</a>
            </li>

            <li>
                ${pageContext.request.contextPath}/receptionist/patientsPatients</a>
            </li>

            <li>
                ${pageContext.request.contextPath}/receptionist/appointmentsAppointments</a>
            </li>
        </ul>
    </aside>

    <main class="hms-role-main">

        <header class="hms-role-topbar">
            <h2>Receptionist Dashboard</h2>

            <div class="hms-role-user-area">
                <span class="hms-role-badge">RECEPTIONIST</span>
                ${pageContext.request.contextPath}/logoutLogout</a>
            </div>
        </header>

        <section class="hms-role-content">

            <div class="hms-role-heading">
                <h1>Welcome, Receptionist</h1>
                <p>Manage front desk views, doctor availability, patient lookup and appointment schedule.</p>
            </div>

            <div class="hms-role-stats">

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-blue">DR</div>
                    <h4>Doctors</h4>
                    <h2>View</h2>
                    <span>Check doctor availability</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-green">PT</div>
                    <h4>Patients</h4>
                    <h2>View</h2>
                    <span>Look up patient records</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-orange">AP</div>
                    <h4>Appointments</h4>
                    <h2>View</h2>
                    <span>Check appointment schedule</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-purple">OK</div>
                    <h4>Portal Status</h4>
                    <h2>Live</h2>
                    <span>Reception portal is active</span>
                </div>

            </div>

            <div class="hms-role-grid">

                <div class="hms-role-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-role-actions">
                        ${pageContext.request.contextPath}/receptionist/doctors
                        View Doctors
                        </a>

                        ${pageContext.request.contextPath}/receptionist/patients
                        View Patients
                        </a>

                        ${pageContext.request.contextPath}/receptionist/appointments
                        View Appointments
                        </a>

                        ${pageContext.request.contextPath}/receptionist/dashboard
                        Refresh Dashboard
                        </a>
                    </div>
                </div>

                <div class="hms-role-panel">
                    <h3>Reception Summary</h3>

                    <ul class="hms-role-list">
                        <li>Receptionist dashboard loaded successfully.</li>
                        <li>Doctor availability view is connected.</li>
                        <li>Patient lookup view is connected.</li>
                        <li>Appointment schedule view is connected.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>