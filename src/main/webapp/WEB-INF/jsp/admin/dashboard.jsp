<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-dashboard.css">
</head>
<body>

<div class="hms-admin-page">

    <aside class="hms-sidebar">

        <div class="hms-logo">
            <h1>HMS</h1>
            <p>Hospital Management System</p>
        </div>

        <p class="hms-menu-title">Admin Menu</p>

        <ul class="hms-nav">
            <li>
                <a class="active" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/admin/doctors">Doctors</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/admin/patients">Patients</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/admin/appointments">Appointments</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/admin/wards">Wards &amp; Beds</a>
            </li>

            <li>
                <a href="#">Medications</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/admin/treatments">Treatments</a>
            </li>

            <li>
                <a href="${pageContext.request.contextPath}/admin/bills">Billing</a>
            </li>

            <li>
                <a href="#">Reports</a>
            </li>
        </ul>
    </aside>

    <main class="hms-main">

        <header class="hms-topbar">
            <h2>Admin Control Center</h2>

            <div class="hms-user-area">
                <span class="hms-role-badge">ADMIN</span>
                <a class="hms-logout" href="${pageContext.request.contextPath}/logout">Logout</a>
            </div>
        </header>

        <section class="hms-content">

            <div class="hms-heading">
                <h1>Welcome, Admin</h1>
                <p>Manage doctors, patients, appointments, billing and hospital operations from one place.</p>
            </div>

            <div class="hms-stats-grid">

                <div class="hms-card">
                    <div class="hms-icon hms-blue">DR</div>
                    <h4>Total Doctors</h4>
                    <h2>${doctorCount}</h2>
                    <span>Doctor records in system</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-green">PT</div>
                    <h4>Total Patients</h4>
                    <h2>${patientCount}</h2>
                    <span>Registered patient records</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-orange">AP</div>
                    <h4>Appointments</h4>
                    <h2>${appointmentCount}</h2>
                    <span>Total scheduled appointments</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-purple">BL</div>
                    <h4>Pending Bills</h4>
                    <h2>${pendingBillCount}</h2>
                    <span>Unpaid or partial bills</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-blue">WD</div>
                    <h4>Total Wards</h4>
                    <h2>${wardCount}</h2>
                    <span>Hospital ward records</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-green">TR</div>
                    <h4>Treatments</h4>
                    <h2>${treatmentCount}</h2>
                    <span>Treatment records created</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-orange">BI</div>
                    <h4>Total Bills</h4>
                    <h2>${billCount}</h2>
                    <span>Billing records generated</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-purple">OK</div>
                    <h4>System Status</h4>
                    <h2>Live</h2>
                    <span>Security and database active</span>
                </div>

            </div>

            <div class="hms-lower-grid">

                <div class="hms-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-actions">
                        <a class="hms-action" href="${pageContext.request.contextPath}/admin/doctors/new">Add Doctor</a>
                        <a class="hms-action" href="${pageContext.request.contextPath}/admin/patients/new">Register Patient</a>
                        <a class="hms-action" href="${pageContext.request.contextPath}/admin/appointments/new">Create Appointment</a>
                        <a class="hms-action" href="${pageContext.request.contextPath}/admin/treatments/new">Add Treatment</a>
                        <a class="hms-action" href="${pageContext.request.contextPath}/admin/bills/new">Generate Bill</a>
                        <a class="hms-action" href="${pageContext.request.contextPath}/admin/wards/new">Add Ward</a>
                    </div>
                </div>

                <div class="hms-panel">
                    <h3>Recent System Summary</h3>

                    <ul class="hms-activity">
                        <li>Doctors available in system: ${doctorCount}</li>
                        <li>Patients registered in system: ${patientCount}</li>
                        <li>Appointments created: ${appointmentCount}</li>
                        <li>Treatment records created: ${treatmentCount}</li>
                        <li>Total bills generated: ${billCount}</li>
                        <li>Pending payment records: ${pendingBillCount}</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>