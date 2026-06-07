<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Treatments | HMS</title>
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
            <h2>Treatment Management</h2>
            <a href="/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Treatments</h1>
                    <p>Track diagnosis, treatment plans and patient progress.</p>
                </div>

                <a href="/admin/treatments/new" class="primary-btn">Add Treatment</a>
            </div>

            <div class="card">

                <c:choose>
                    <c:when test="${empty treatments}">
                        <div class="empty">
                            <h3>No treatments found</h3>
                            <p>Click Add Treatment to create the first treatment record.</p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Patient</th>
                                <th>Doctor</th>
                                <th>Diagnosis</th>
                                <th>Progress</th>
                                <th>Start</th>
                                <th>End</th>
                                <th>Remarks</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="treatment" items="${treatments}">
                                <tr>
                                    <td>${treatment.treatmentId}</td>
                                    <td>${treatment.patient.name}</td>
                                    <td>${treatment.doctor.name}</td>
                                    <td>${treatment.diagnosis}</td>
                                    <td><span class="badge">${treatment.progressStatus}</span></td>
                                    <td>${treatment.startDate}</td>
                                    <td>${treatment.endDate}</td>
                                    <td>${treatment.remarks}</td>
                                    <td>
                                        <a href="/admin/treatments/edit/${treatment.treatmentId}" class="action-link edit">Edit</a>
                                        <a href="/admin/treatments/delete/${treatment.treatmentId}" class="action-link delete">Delete</a>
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