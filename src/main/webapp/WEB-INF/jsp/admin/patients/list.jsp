<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patients | HMS</title>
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
                <a class="active" href="${pageContext.request.contextPath}/admin/patients">Patients</a>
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
            <h2>Patient Management</h2>
            <a href="/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Patients</h1>
                    <p>Register, update, view and manage patient records.</p>
                </div>

                <a href="/admin/patients/new" class="primary-btn">Register Patient</a>
            </div>

            <div class="card">

                <c:choose>
                    <c:when test="${empty patients}">
                        <div class="empty">
                            <h3>No patients found</h3>
                            <p>Click Register Patient to create the first patient record.</p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>DOB</th>
                                <th>Gender</th>
                                <th>Contact</th>
                                <th>Email</th>
                                <th>Blood</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="patient" items="${patients}">
                                <tr>
                                    <td>${patient.patientId}</td>
                                    <td>${patient.name}</td>
                                    <td>${patient.dateOfBirth}</td>
                                    <td>${patient.gender}</td>
                                    <td>${patient.contactNumber}</td>
                                    <td>${patient.email}</td>
                                    <td>${patient.bloodGroup}</td>
                                    <td><span class="badge">${patient.status}</span></td>
                                    <td>
                                        <a href="/admin/patients/edit/${patient.patientId}" class="action-link edit">Edit</a>
                                        <a href="/admin/patients/delete/${patient.patientId}" class="action-link delete"
                                           onclick="return confirm('Are you sure you want to delete this patient?')">Delete</a>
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