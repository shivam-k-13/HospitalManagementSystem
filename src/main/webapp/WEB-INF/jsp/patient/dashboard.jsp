<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/css/role-dashboard.css">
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
            <li><a href="/patient/dashboard" class="active">Dashboard</a></li>
            <li><a href="#">Book Appointment</a></li>
            <li><a href="#">My Doctors</a></li>
            <li><a href="#">Treatment Progress</a></li>
            <li><a href="#">Medical History</a></li>
            <li><a href="#">Bills</a></li>
        </ul>
    </aside>

    <main class="hms-role-main">

        <header class="hms-role-topbar">
            <h2>Patient Dashboard</h2>

            <div class="hms-role-user-area">
                <span class="hms-role-badge">PATIENT</span>
                <a href="/logout" class="hms-role-logout">Logout</a>
            </div>
        </header>

        <section class="hms-role-content">

            <div class="hms-role-heading">
                <h1>Welcome, Patient</h1>
                <p>Book appointments, track treatment progress, view bills and access medical records.</p>
            </div>

            <div class="hms-role-stats">

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-blue">BK</div>
                    <h4>Upcoming Appointment</h4>
                    <h2>0</h2>
                    <span>Booking module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-green">DR</div>
                    <h4>Assigned Doctors</h4>
                    <h2>0</h2>
                    <span>Doctor module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-orange">TP</div>
                    <h4>Treatment Progress</h4>
                    <h2>0%</h2>
                    <span>Treatment module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-purple">BL</div>
                    <h4>Pending Bills</h4>
                    <h2>0</h2>
                    <span>Billing module pending</span>
                </div>

            </div>

            <div class="hms-role-grid">

                <div class="hms-role-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-role-actions">
                        <a href="#" class="hms-role-action">Book Appointment</a>
                        <a href="#" class="hms-role-action">View Doctors</a>
                        <a href="#" class="hms-role-action">View Treatment Progress</a>
                        <a href="#" class="hms-role-action">View Bills</a>
                    </div>
                </div>

                <div class="hms-role-panel">
                    <h3>Health Timeline</h3>

                    <ul class="hms-role-list">
                        <li>Patient dashboard loaded successfully.</li>
                        <li>Appointment booking will be connected soon.</li>
                        <li>Treatment progress timeline will be added later.</li>
                        <li>Billing and invoices will be linked after billing module.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>
