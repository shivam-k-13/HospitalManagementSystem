<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Receptionist Patients | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-module.css">
</head>
<body>

<div class="page">

    <aside class="sidebar">
        <div class="logo">
            <h1>HMS</h1>
            <p>Receptionist Portal</p>
        </div>

        <p class="menu-title">Reception Menu</p>

        <ul class="nav">
            <li><a href="${pageContext.request.contextPath}/receptionist/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/receptionist/doctors">Doctors</a></li>
            <li><a class="active" href="${pageContext.request.contextPath}/receptionist/patients">Patients</a></li>
            <li><a href="${pageContext.request.contextPath}/receptionist/appointments">Appointments</a></li>
        </ul>
    </aside>

    <main class="main">

        <header class="topbar">
            <h2>Patients</h2>
            <a class="logout" href="${pageContext.request.contextPath}/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Patient Lookup</h1>
                    <p>View registered patient records.</p>
                </div>

                <a class="primary-btn" href="${pageContext.request.contextPath}/admin/patients/new">Register Patient</a>
            </div>

            <div class="card">
                <c:choose>
                    <c:when test="${empty patients}">
                        <div class="empty">
                            <h3>No patients found</h3>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Gender</th>
                                <th>Contact</th>
                                <th>Blood</th>
                                <th>Status</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="patient" items="${patients}">
                                <tr>
                                    <td>${patient.patientId}</td>
                                    <td>${patient.name}</td>
                                    <td>${patient.gender}</td>
                                    <td>${patient.contactNumber}</td>
                                    <td>${patient.bloodGroup}</td>
                                    <td><span class="badge">${patient.status}</span></td>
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