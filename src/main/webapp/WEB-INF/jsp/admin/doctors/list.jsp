<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctors | HMS</title>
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
            <h2>Doctor Management</h2>
            <a href="/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Doctors</h1>
                    <p>Add, update, view and remove doctor profiles.</p>
                </div>

                <a href="/admin/doctors/new" class="primary-btn">Add Doctor</a>
            </div>

            <div class="card">

                <c:choose>
                    <c:when test="${empty doctors}">
                        <div class="empty">
                            <h3>No doctors found</h3>
                            <p>Click Add Doctor to create the first doctor profile.</p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Specialization</th>
                                <th>Contact</th>
                                <th>Email</th>
                                <th>Schedule</th>
                                <th>Salary</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="doctor" items="${doctors}">
                                <tr>
                                    <td>${doctor.doctorId}</td>
                                    <td>${doctor.name}</td>
                                    <td>${doctor.specialization}</td>
                                    <td>${doctor.contactNumber}</td>
                                    <td>${doctor.email}</td>
                                    <td>${doctor.availabilitySchedule}</td>
                                    <td>${doctor.salary}</td>
                                    <td><span class="badge">${doctor.status}</span></td>
                                    <td>
                                        <a class="action-link edit" href="/admin/doctors/edit/${doctor.doctorId}">Edit</a>
                                        <a class="action-link delete" href="/admin/doctors/delete/${doctor.doctorId}" onclick="return confirm('Delete this doctor?')">Delete</a>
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
