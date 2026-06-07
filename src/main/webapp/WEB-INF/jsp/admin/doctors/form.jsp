<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/css/doctor-module.css">
</head>
<body>

<div class="page">

    <aside class="sidebar">
        <div class="logo">
            <h1>HMS</h1>
            <p>Hospital Management System</p>
        </div>

        <p class="menu-title">Admin Menu</p>

        <ul class="nav">
            <li>
                <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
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

    <main class="main">

        <header class="topbar">
            <h2>${pageTitle}</h2>
            <a href="/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>${pageTitle}</h1>
                    <p>Enter doctor profile, salary and availability details.</p>
                </div>

                <a href="/admin/doctors" class="secondary-btn">Back to List</a>
            </div>

            <div class="card">

                <form action="${formAction}" method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>Name</label>
                            <input type="text" name="name" value="${doctor.name}" required>
                        </div>

                        <div class="form-group">
                            <label>Specialization</label>
                            <input type="text" name="specialization" value="${doctor.specialization}" required>
                        </div>

                        <div class="form-group">
                            <label>Contact Number</label>
                            <input type="text" name="contactNumber" value="${doctor.contactNumber}" required>
                        </div>

                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" value="${doctor.email}">
                        </div>

                        <div class="form-group">
                            <label>Availability Schedule</label>
                            <input type="text" name="availabilitySchedule" value="${doctor.availabilitySchedule}" placeholder="Mon-Fri, 10 AM - 4 PM">
                        </div>

                        <div class="form-group">
                            <label>Salary</label>
                            <input type="number" step="0.01" name="salary" value="${doctor.salary}" required>
                        </div>

                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="ACTIVE">ACTIVE</option>
                                <option value="ON_LEAVE">ON_LEAVE</option>
                                <option value="INACTIVE">INACTIVE</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Joining Date</label>
                            <input type="date" name="joiningDate" value="${doctor.joiningDate}">
                        </div>

                    </div>

                    <div class="form-actions">
                        <button type="submit" class="primary-btn">Save Doctor</button>
                        <a href="/admin/doctors" class="secondary-btn">Cancel</a>
                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>
