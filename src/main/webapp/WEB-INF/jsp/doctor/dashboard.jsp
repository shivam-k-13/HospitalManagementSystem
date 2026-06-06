<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/css/role-dashboard.css">
</head>
<body>

<div class="hms-role-page">

    <aside class="hms-role-sidebar">
        <div class="hms-role-logo">
            <h1>HMS</h1>
            <p>Doctor Workspace</p>
        </div>

        <p class="hms-role-menu-title">Doctor Menu</p>

        <ul class="hms-role-nav">
            <li><a href="/doctor/dashboard" class="active">Dashboard</a></li>
            <li><a href="#">My Patients</a></li>
            <li><a href="#">Appointments</a></li>
            <li><a href="#">Patient Records</a></li>
            <li><a href="#">Treatments</a></li>
            <li><a href="#">Prescriptions</a></li>
            <li><a href="#">Salary</a></li>
        </ul>
    </aside>

    <main class="hms-role-main">

        <header class="hms-role-topbar">
            <h2>Doctor Dashboard</h2>

            <div class="hms-role-user-area">
                <span class="hms-role-badge">DOCTOR</span>
                <a href="/logout" class="hms-role-logout">Logout</a>
            </div>
        </header>

        <section class="hms-role-content">

            <div class="hms-role-heading">
                <h1>Welcome, Doctor</h1>
                <p>View appointments, assigned patients, records, treatments and daily progress.</p>
            </div>

            <div class="hms-role-stats">

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-blue">AP</div>
                    <h4>Today's Appointments</h4>
                    <h2>0</h2>
                    <span>Appointments module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-green">PT</div>
                    <h4>Assigned Patients</h4>
                    <h2>0</h2>
                    <span>Patient records pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-orange">TR</div>
                    <h4>Active Treatments</h4>
                    <h2>0</h2>
                    <span>Treatment module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-purple">₹</div>
                    <h4>Salary</h4>
                    <h2>0</h2>
                    <span>Salary module pending</span>
                </div>

            </div>

            <div class="hms-role-grid">

                <div class="hms-role-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-role-actions">
                        <a href="#" class="hms-role-action">View My Patients</a>
                        <a href="#" class="hms-role-action">View Appointments</a>
                        <a href="#" class="hms-role-action">Add Treatment Note</a>
                        <a href="#" class="hms-role-action">Create Prescription</a>
                    </div>
                </div>

                <div class="hms-role-panel">
                    <h3>Upcoming Work</h3>

                    <ul class="hms-role-list">
                        <li>Doctor dashboard loaded successfully.</li>
                        <li>Patient assignment will be connected soon.</li>
                        <li>Treatment progress module will be added later.</li>
                        <li>Prescription module will be linked after appointments.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>
