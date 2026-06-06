<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Receptionist Dashboard | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/css/role-dashboard.css">
</head>
<body>

<div class="hms-role-page">

    <aside class="hms-role-sidebar">
        <div class="hms-role-logo">
            <h1>HMS</h1>
            <p>Front Desk Portal</p>
        </div>

        <p class="hms-role-menu-title">Reception Menu</p>

        <ul class="hms-role-nav">
            <li><a href="/receptionist/dashboard" class="active">Dashboard</a></li>
            <li><a href="#">Register Patient</a></li>
            <li><a href="#">Book Appointment</a></li>
            <li><a href="#">Doctor Availability</a></li>
            <li><a href="#">Patient Lookup</a></li>
            <li><a href="#">Billing Desk</a></li>
        </ul>
    </aside>

    <main class="hms-role-main">

        <header class="hms-role-topbar">
            <h2>Receptionist Dashboard</h2>

            <div class="hms-role-user-area">
                <span class="hms-role-badge">RECEPTIONIST</span>
                <a href="/logout" class="hms-role-logout">Logout</a>
            </div>
        </header>

        <section class="hms-role-content">

            <div class="hms-role-heading">
                <h1>Welcome, Receptionist</h1>
                <p>Handle patient registration, appointment booking, doctor availability and front desk operations.</p>
            </div>

            <div class="hms-role-stats">

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-blue">RG</div>
                    <h4>New Registrations</h4>
                    <h2>0</h2>
                    <span>Patient module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-green">AP</div>
                    <h4>Appointments Today</h4>
                    <h2>0</h2>
                    <span>Appointment module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-orange">DA</div>
                    <h4>Doctors Available</h4>
                    <h2>0</h2>
                    <span>Doctor module pending</span>
                </div>

                <div class="hms-role-card">
                    <div class="hms-role-icon hms-purple">BD</div>
                    <h4>Billing Desk</h4>
                    <h2>0</h2>
                    <span>Billing module pending</span>
                </div>

            </div>

            <div class="hms-role-grid">

                <div class="hms-role-panel">
                    <h3>Quick Actions</h3>

                    <div class="hms-role-actions">
                        <a href="#" class="hms-role-action">Register Patient</a>
                        <a href="#" class="hms-role-action">Book Appointment</a>
                        <a href="#" class="hms-role-action">Check Doctor Availability</a>
                        <a href="#" class="hms-role-action">Search Patient</a>
                    </div>
                </div>

                <div class="hms-role-panel">
                    <h3>Front Desk Activity</h3>

                    <ul class="hms-role-list">
                        <li>Receptionist dashboard loaded successfully.</li>
                        <li>Patient registration will be connected soon.</li>
                        <li>Appointment booking will be added after doctor module.</li>
                        <li>Billing desk will be linked in billing phase.</li>
                    </ul>
                </div>

            </div>

        </section>

    </main>

</div>

</body>
</html>
