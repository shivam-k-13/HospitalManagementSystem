<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="/css/admin-dashboard.css">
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
            <li><a href="/admin/dashboard" class="active">Dashboard</a></li>
            <li><a href="#">Doctors</a></li>
            <li><a href="#">Patients</a></li>
            <li><a href="#">Appointments</a></li>
            <li><a href="#">Wards &amp; Beds</a></li>
            <li><a href="#">Medications</a></li>
            <li><a href="#">Treatments</a></li>
            <li><a href="#">Billing</a></li>
            <li><a href="#">Reports</a></li>
        </ul>

    </aside>

    <main class="hms-main">

        <header class="hms-topbar">
            <h2>Admin Control Center</h2>

            <div class="hms-user-area">
                <span class="hms-role-badge">ADMIN</span>
                <a href="/logout" class="hms-logout">Logout</a>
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
                    <h2>0</h2>
                    <span>Ready for Doctor module</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-green">PT</div>
                    <h4>Total Patients</h4>
                    <h2>0</h2>
                    <span>Ready for Patient module</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-orange">AP</div>
                    <h4>Appointments</h4>
                    <h2>0</h2>
                    <span>Today</span>
                </div>

                <div class="hms-card">
                    <div class="hms-icon hms-purple">BL</div>
                    <h4>Pending Bills</h4>
                    <h2>0</h2>
                    <span>Billing module pending</span>
                </div>

            </div>

            <div class="hms-lower-grid">

                <div class="hms-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-actions">
                        <a href="#" class="hms-action">Add Doctor</a>
                        <a href="#" class="hms-action">Register Patient</a>
                        <a href="#" class="hms-action">Create Appointment</a>
                        <a href="#" class="hms-action">Generate Bill</a>
                        <a href="#" class="hms-action">Manage Ward</a>
                        <a href="#" class="hms-action">View Reports</a>
                    </div>
                </div>

                <div class="hms-panel">
                    <h3>Recent Activity</h3>

                    <ul class="hms-activity">
                        <li>Admin dashboard loaded successfully.</li>
                        <li>Security login and HTTP session are active.</li>
                        <li>Doctor module will be connected next.</li>
                        <li>Patient module will be added after doctor CRUD.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>