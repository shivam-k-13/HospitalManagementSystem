<%@ taglib prefix="c" uri="jakarta.tags.core" %>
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
                    <p>Select patient, doctor, date, time slot and appointment status.</p>
                </div>

                <a href="/admin/appointments" class="secondary-btn">Back to List</a>
            </div>

            <div class="card">

                <form action="${formAction}" method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>Patient</label>
                            <select name="patientId" required>
                                <option value="">Select Patient</option>
                                <c:forEach var="patient" items="${patients}">
                                    <option value="${patient.patientId}" ${patient.patientId == selectedPatientId ? 'selected' : ''}>
                                        ${patient.name} - ${patient.contactNumber}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Doctor</label>
                            <select name="doctorId" required>
                                <option value="">Select Doctor</option>
                                <c:forEach var="doctor" items="${doctors}">
                                    <option value="${doctor.doctorId}" ${doctor.doctorId == selectedDoctorId ? 'selected' : ''}>
                                        ${doctor.name} - ${doctor.specialization}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Appointment Date</label>
                            <input type="date" name="appointmentDate" value="${appointment.appointmentDate}" required>
                        </div>

                        <div class="form-group">
                            <label>Time Slot</label>
                            <input type="text" name="timeSlot" value="${appointment.timeSlot}" placeholder="10:00 AM - 10:30 AM" required>
                        </div>

                        <div class="form-group">
                            <label>Status</label>
                            <select name="status">
                                <option value="CONFIRMED">CONFIRMED</option>
                                <option value="PENDING">PENDING</option>
                                <option value="COMPLETED">COMPLETED</option>
                                <option value="CANCELLED">CANCELLED</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Reason</label>
                            <input type="text" name="reason" value="${appointment.reason}" placeholder="Fever, checkup, follow-up, etc.">
                        </div>

                    </div>

                    <div class="form-actions">
                        <button type="submit" class="primary-btn">Save Appointment</button>
                        <a href="/admin/appointments" class="secondary-btn">Cancel</a>
                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>