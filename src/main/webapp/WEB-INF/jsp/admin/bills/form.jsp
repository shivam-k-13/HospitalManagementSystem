<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/doctor-module.css">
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
            <a href="${pageContext.request.contextPath}/logout" class="logout">Logout</a>
        </header>

        <section class="content">

            <div class="heading-row">
                <div>
                    <h1>${pageTitle}</h1>
                    <p>Select patient and enter billing charges. Total amount is calculated automatically after saving.</p>
                </div>

                <a href="${pageContext.request.contextPath}/admin/bills" class="secondary-btn">Back to List</a>
            </div>

            <div class="card">

                <form action="${pageContext.request.contextPath}${formAction}" method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>Patient</label>
                            <select name="patientId" required>
                                <option value="">Select Patient</option>

                                <c:forEach var="patient" items="${patients}">
                                    <option value="${patient.patientId}" ${patient.patientId == selectedPatientId ? 'selected="selected"' : ''}>
                                            ${patient.name} - ${patient.contactNumber}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Appointment Optional</label>
                            <select name="appointmentId">
                                <option value="0">No Appointment Link</option>

                                <c:forEach var="appointment" items="${appointments}">
                                    <option value="${appointment.appointmentId}" ${appointment.appointmentId == selectedAppointmentId ? 'selected="selected"' : ''}>
                                        #${appointment.appointmentId} - ${appointment.patient.name} / ${appointment.doctor.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Treatment Optional</label>
                            <select name="treatmentId">
                                <option value="0">No Treatment Link</option>

                                <c:forEach var="treatment" items="${treatments}">
                                    <option value="${treatment.treatmentId}" ${treatment.treatmentId == selectedTreatmentId ? 'selected="selected"' : ''}>
                                        #${treatment.treatmentId} - ${treatment.patient.name} / ${treatment.diagnosis}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Consultation Fee</label>
                            <input type="number"
                                   step="0.01"
                                   name="consultationFee"
                                   value="${bill.consultationFee}"
                                   placeholder="500">
                        </div>

                        <div class="form-group">
                            <label>Medicine Charges</label>
                            <input type="number"
                                   step="0.01"
                                   name="medicineCharges"
                                   value="${bill.medicineCharges}"
                                   placeholder="1200">
                        </div>

                        <div class="form-group">
                            <label>Room Charges</label>
                            <input type="number"
                                   step="0.01"
                                   name="roomCharges"
                                   value="${bill.roomCharges}"
                                   placeholder="2500">
                        </div>

                        <div class="form-group">
                            <label>Other Charges</label>
                            <input type="number"
                                   step="0.01"
                                   name="otherCharges"
                                   value="${bill.otherCharges}"
                                   placeholder="300">
                        </div>

                        <div class="form-group">
                            <label>Payment Status</label>
                            <select name="paymentStatus">
                                <option value="UNPAID" ${bill.paymentStatus == 'UNPAID' ? 'selected="selected"' : ''}>UNPAID</option>
                                <option value="PAID" ${bill.paymentStatus == 'PAID' ? 'selected="selected"' : ''}>PAID</option>
                                <option value="PARTIAL" ${bill.paymentStatus == 'PARTIAL' ? 'selected="selected"' : ''}>PARTIAL</option>
                                <option value="CANCELLED" ${bill.paymentStatus == 'CANCELLED' ? 'selected="selected"' : ''}>CANCELLED</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Bill Date</label>
                            <input type="date"
                                   name="billDate"
                                   value="${bill.billDate}">
                        </div>

                        <div class="form-group">
                            <label>Notes</label>
                            <input type="text"
                                   name="notes"
                                   value="${bill.notes}"
                                   placeholder="Payment remarks or billing notes">
                        </div>

                    </div>

                    <div class="form-actions">
                        <button type="submit" class="primary-btn">Save Bill</button>
                        <a href="${pageContext.request.contextPath}/admin/bills" class="secondary-btn">Cancel</a>
                    </div>

                </form>

            </div>

        </section>

    </main>

</div>

</body>
</html>