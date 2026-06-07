<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Appointments | HMS</title>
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
            <h2>Appointment Management</h2>
            <a href="/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Appointments</h1>
                    <p>Schedule, update and manage patient appointments with doctors.</p>
                </div>

                <a href="/admin/appointments/new" class="primary-btn">Create Appointment</a>
            </div>

            <div class="card">

                <c:choose>
                    <c:when test="${empty appointments}">
                        <div class="empty">
                            <h3>No appointments found</h3>
                            <p>Click Create Appointment to schedule the first appointment.</p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Patient</th>
                                <th>Doctor</th>
                                <th>Specialization</th>
                                <th>Date</th>
                                <th>Time Slot</th>
                                <th>Status</th>
                                <th>Reason</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="appointment" items="${appointments}">
                                <tr>
                                    <td>${appointment.appointmentId}</td>
                                    <td>${appointment.patient.name}</td>
                                    <td>${appointment.doctor.name}</td>
                                    <td>${appointment.doctor.specialization}</td>
                                    <td>${appointment.appointmentDate}</td>
                                    <td>${appointment.timeSlot}</td>
                                    <td><span class="badge">${appointment.status}</span></td>
                                    <td>${appointment.reason}</td>
                                    <td>
                                        <a href="/admin/appointments/edit/${appointment.appointmentId}" class="action-link edit">Edit</a>
                                        <a href="/admin/appointments/delete/${appointment.appointmentId}" class="action-link delete">Delete</a>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>

            </div>

        </section>

    </main>

</div>

</body>
</html>