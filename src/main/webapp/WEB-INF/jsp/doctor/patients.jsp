<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctor Patients | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-module.css">
</head>
<body>

<div class="page">

    <aside class="sidebar">
        <div class="logo">
            <h1>HMS</h1>
            <p>Doctor Portal</p>
        </div>

        <p class="menu-title">Doctor Menu</p>

        <ul class="nav">
            <li><a href="${pageContext.request.contextPath}/doctor/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/doctor/appointments">Appointments</a></li>
            <li><a class="active" href="${pageContext.request.contextPath}/doctor/patients">Patients</a></li>
            <li><a href="${pageContext.request.contextPath}/doctor/treatments">Treatments</a></li>
        </ul>
    </aside>

    <main class="main">

        <header class="topbar">
            <h2>Patient Records</h2>
            <a class="logout" href="${pageContext.request.contextPath}/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Patients</h1>
                    <p>View patient records and medical details.</p>
                </div>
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
                                <th>DOB</th>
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
                                    <td>${patient.dateOfBirth}</td>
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