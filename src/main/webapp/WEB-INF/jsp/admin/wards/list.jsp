<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Wards | HMS</title>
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
            <h2>Ward Management</h2>
            <a class="logout" href="/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>Wards</h1>
                    <p>Add, update, view and remove hospital wards.</p>
                </div>

                <a class="primary-btn" href="/admin/wards/new">Add Ward</a>
            </div>

            <div class="card">

                <c:choose>
                    <c:when test="${empty wards}">
                        <div class="empty">
                            <h3>No wards found</h3>
                            <p>Click Add Ward to create the first ward.</p>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <table class="table">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Ward Name</th>
                                <th>Type</th>
                                <th>Capacity</th>
                                <th>Status</th>
                                <th>Description</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="ward" items="${wards}">
                                <tr>
                                    <td>${ward.wardId}</td>
                                    <td>${ward.wardName}</td>
                                    <td>${ward.wardType}</td>
                                    <td>${ward.capacity}</td>
                                    <td><span class="badge">${ward.status}</span></td>
                                    <td>${ward.description}</td>
                                    <td>
                                        <a class="action-link edit" href="/admin/wards/edit/${ward.wardId}">Edit</a>
                                        <a class="action-link delete" href="/admin/wards/delete/${ward.wardId}">Delete</a>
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