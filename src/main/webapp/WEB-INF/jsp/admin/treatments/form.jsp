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
                    <p>Select patient, doctor and enter diagnosis, plan and progress.</p>
                </div>

                <a href="/admin/treatments" class="secondary-btn">Back to List</a>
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
                            <label>Appointment Optional</label>
                            <select name="appointmentId">
                                <option value="0">No Appointment Link</option>
                                <c:forEach var="appointment" items="${appointments}">
                                    <option value="${appointment.appointmentId}" ${appointment.appointmentId == selectedAppointmentId ? 'selected' : ''}>
                                        #${appointment.appointmentId} - ${appointment.patient.name} / ${appointment.doctor.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Diagnosis</label>
                            <input type="text" name="diagnosis" value="${treatment.diagnosis}" required>
                        </div>

                        <div class="form-group">
                            <label>Treatment Plan</label>
                            <input type="text" name="treatmentPlan" value="${treatment.treatmentPlan}" placeholder="Medication, therapy, follow-up, etc.">
                        </div>

                        <div class="form-group">
                            <label>Progress Status</label>
                            <select name="progressStatus">
                                <option value="STARTED">STARTED</option>
                                <option value="IN_PROGRESS">IN_PROGRESS</option>
                                <option value="IMPROVING">IMPROVING</option>
                                <option value="COMPLETED">COMPLETED</option>
                                <option value="REFERRED">REFERRED</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Start Date</label>
                            <input type="date" name="startDate" value="${treatment.startDate}">
                        </div>

                        <div class="form-group">
                            <label>End Date</label>
                            <input type="date" name="endDate" value="${treatment.endDate}">
                        </div>

                        <div class="form-group">
                            <label>Remarks</label>
                            <input type="text" name="remarks" value="${treatment.remarks}" placeholder="Progress notes or additional comments">
                        </div>

                    </div>

                    <div class="form-actions">
                        <button type="submit" class="primary-btn">Save Treatment</button>
                        <a href="/admin/treatments" class="secondary-btn">Cancel</a>
                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>