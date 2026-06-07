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
            <a href="/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>${pageTitle}</h1>
                    <p>Enter patient identity, contact and medical details.</p>
                </div>

                <a href="/admin/patients" class="secondary-btn">Back to List</a>
            </div>

            <div class="card">

                <form action="${formAction}" method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>Name</label>
                            <input type="text" name="name" value="${patient.name}" required>
                        </div>

                        <div class="form-group">
                            <label>Date of Birth</label>
                            <input type="date" name="dateOfBirth" value="${patient.dateOfBirth}">
                        </div>

                        <div class="form-group">
                            <label>Gender</label>
                            <select name="gender">
                                <option value="">Select</option>
                                <option value="MALE">MALE</option>
                                <option value="FEMALE">FEMALE</option>
                                <option value="OTHER">OTHER</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Contact Number</label>
                            <input type="text" name="contactNumber" value="${patient.contactNumber}" required>
                        </div>

                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" name="email" value="${patient.email}">
                        </div>

                        <div class="form-group">
                            <label>Blood Group</label>
                            <input type="text" name="bloodGroup" value="${patient.bloodGroup}" placeholder="A+, B+, O-">
                        </div>

                        <div class="form-group">
                            <label>Address</label>
                            <input type="text" name="address" value="${patient.address}">
                        </div>

                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="ACTIVE">ACTIVE</option>
                                <option value="ADMITTED">ADMITTED</option>
                                <option value="DISCHARGED">DISCHARGED</option>
                                <option value="INACTIVE">INACTIVE</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Registered Date</label>
                            <input type="date" name="registeredDate" value="${patient.registeredDate}">
                        </div>

                        <div class="form-group">
                            <label>Medical History</label>
                            <input type="text" name="medicalHistory" value="${patient.medicalHistory}" placeholder="Diabetes, BP, allergies, etc.">
                        </div>

                    </div>

                    <div class="form-actions">
                        <button type="submit" class="primary-btn">Save Patient</button>
                        <a href="/admin/patients" class="secondary-btn">Cancel</a>
                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>