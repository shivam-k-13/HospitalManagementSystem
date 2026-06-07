<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Treatments | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-module.css">
</head>
<body>

<div class="page">

    <aside class="sidebar">
        <div class="logo">
            <h1>HMS</h1>
            <p>Patient Portal</p>
        </div>

        <p class="menu-title">Patient Menu</p>

        <ul class="nav">
            <li><a href="${pageContext.request.contextPath}/patient/dashboard">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/patient/appointments">Appointments</a></li>
            <li><a class="active" href="${pageContext.request.contextPath}/patient/treatments">Treatments</a></li>
            <li><a href="${pageContext.request.contextPath}/patient/bills">Bills</a></li>
        </ul>
    </aside>

    <main class="main">

        <header class="topbar">
            <h2>Treatment Progress</h2>
            <a class="logout" href="${pageContext.request.contextPath}/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Treatments</h1>
                    <p>View diagnosis, treatment progress and doctor remarks.</p>
                </div>
            </div>

            <div class="card">
                <c:choose>
                    <c:when test="${empty treatments}">
                        <div class="empty">
                            <h3>No treatments found</h3>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Doctor</th>
                                <th>Diagnosis</th>
                                <th>Treatment Plan</th>
                                <th>Progress</th>
                                <th>Start</th>
                                <th>End</th>
                                <th>Remarks</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="treatment" items="${treatments}">
                                <tr>
                                    <td>${treatment.treatmentId}</td>
                                    <td>${treatment.doctor.name}</td>
                                    <td>${treatment.diagnosis}</td>
                                    <td>${treatment.treatmentPlan}</td>
                                    <td><span class="badge">${treatment.progressStatus}</span></td>
                                    <td>${treatment.startDate}</td>
                                    <td>${treatment.endDate}</td>
                                    <td>${treatment.remarks}</td>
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