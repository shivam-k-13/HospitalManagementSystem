<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bills | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="<c:url value='/css/doctor-module.css' />">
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
            <h2>Billing Management</h2>
            <a class="logout" href="<c:url value='/logout' />">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Bills</h1>
                    <p>Generate, update and manage patient billing records.</p>
                </div>

                <a class="primary-btn" href="<c:url value='/admin/bills/new' />">Generate Bill</a>
            </div>

            <div class="card">

                <c:choose>
                    <c:when test="${empty bills}">
                        <div class="empty">
                            <h3>No bills found</h3>
                            <p>Click Generate Bill to create the first bill.</p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Patient</th>
                                <th>Consultation</th>
                                <th>Medicine</th>
                                <th>Room</th>
                                <th>Other</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Bill Date</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="bill" items="${bills}">
                                <tr>
                                    <td>${bill.billId}</td>
                                    <td>${bill.patient.name}</td>
                                    <td>${bill.consultationFee}</td>
                                    <td>${bill.medicineCharges}</td>
                                    <td>${bill.roomCharges}</td>
                                    <td>${bill.otherCharges}</td>
                                    <td><strong>${bill.totalAmount}</strong></td>
                                    <td><span class="badge">${bill.paymentStatus}</span></td>
                                    <td>${bill.billDate}</td>
                                    <td>
                                        <a class="action-link edit"
                                           href="<c:url value='/admin/bills/edit/${bill.billId}' />">Edit</a>

                                        <a class="action-link delete"
                                           href="<c:url value='/admin/bills/delete/${bill.billId}' />"
                                           onclick="return confirm('Delete this bill?');">Delete</a>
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