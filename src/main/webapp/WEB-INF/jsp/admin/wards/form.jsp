<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} | HMS</title>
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
            <h2>${pageTitle}</h2>
            <a class="logout" href="/logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>${pageTitle}</h1>
                    <p>Enter ward details, capacity and status.</p>
                </div>

                <a class="secondary-btn" href="/admin/wards">Back to List</a>
            </div>

            <div class="card">

                <form action="${formAction}" method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>Ward Name</label>
                            <input type="text" name="wardName" value="${ward.wardName}" required>
                        </div>

                        <div class="form-group">
                            <label>Ward Type</label>
                            <select name="wardType" required>
                                <option value="">Select Type</option>
                                <option value="GENERAL">GENERAL</option>
                                <option value="ICU">ICU</option>
                                <option value="EMERGENCY">EMERGENCY</option>
                                <option value="PEDIATRIC">PEDIATRIC</option>
                                <option value="MATERNITY">MATERNITY</option>
                                <option value="PRIVATE">PRIVATE</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Capacity</label>
                            <input type="number" name="capacity" value="${ward.capacity}" required>
                        </div>

                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="ACTIVE">ACTIVE</option>
                                <option value="MAINTENANCE">MAINTENANCE</option>
                                <option value="INACTIVE">INACTIVE</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Description</label>
                            <input type="text" name="description" value="${ward.description}" placeholder="Example: General ward near Block A">
                        </div>

                    </div>

                    <div class="form-actions">
                        <button type="submit" class="primary-btn">Save Ward</button>
                        <a class="secondary-btn" href="/admin/wards">Cancel</a>
                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>