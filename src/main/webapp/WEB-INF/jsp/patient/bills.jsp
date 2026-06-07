<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Bills | HMS</title>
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
            <li><a href="${pageContext.request.contextPath}/patient/treatments">Treatments</a></li>
            <li><a class="active" href="${pageContext.request.contextPath}/patient/bills">Bills</a></li>
        </ul>
    </aside>

    <main class="main">

        <header class="topbar">
            <h2>My Bills</h2>
            <a class="logout" href="${pageContext.request.contextPath}/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Bills</h1>
                    <p>View billing records and payment status.</p>
                </div>
            </div>

            <div class="card">
                <c:choose>
                    <c:when test="${empty bills}">
                        <div class="empty">
                            <h3>No bills found</h3>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Consultation</th>
                                <th>Medicine</th>
                                <th>Room</th>
                                <th>Other</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Date</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="bill" items="${bills}">
                                <tr>
                                    <td>${bill.billId}</td>
                                    <td>${bill.consultationFee}</td>
                                    <td>${bill.medicineCharges}</td>
                                    <td>${bill.roomCharges}</td>
                                    <td>${bill.otherCharges}</td>
                                    <td><strong>${bill.totalAmount}</strong></td>
                                    <td><span class="badge">${bill.paymentStatus}</span></td>
                                    <td>${bill.billDate}</td>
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