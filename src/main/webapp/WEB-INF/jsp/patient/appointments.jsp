<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Appointments | HMS</title>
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
            <li><a class="active" href="${pageContext.request.contextPath}/patient/appointments">Appointments</a></li>
            <li><a href="${pageContext.request.contextPath}/patient/treatments">Treatments</a></li>
            <li><a href="${pageContext.request.contextPath}/patient/bills">Bills</a></li>
        </ul>
    </aside>

    <main class="main">

        <header class="topbar">
            <h2>My Appointments</h2>
            <a class="logout" href="${pageContext.request.contextPath}/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Appointments</h1>
                    <p>View appointment details and status.</p>
                </div>
            </div>

            <div class="card">
                <c:choose>
                    <c:when test="${empty appointments}">
                        <div class="empty">
                            <h3>No appointments found</h3>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Doctor</th>
                                <th>Specialization</th>
                                <th>Date</th>
                                <th>Time Slot</th>
                                <th>Status</th>
                                <th>Reason</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="appointment" items="${appointments}">
                                <tr>
                                    <td>${appointment.appointmentId}</td>
                                    <td>${appointment.doctor.name}</td>
                                    <td>${appointment.doctor.specialization}</td>
                                    <td>${appointment.appointmentDate}</td>
                                    <td>${appointment.timeSlot}</td>
                                    <td><span class="badge">${appointment.status}</span></td>
                                    <td>${appointment.reason}</td>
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