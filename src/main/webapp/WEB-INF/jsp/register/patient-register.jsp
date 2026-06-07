<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Patient Registration | HMS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css">
</head>
<body>

<div class="register-page">

    <div class="register-left">
        <h1>HMS</h1>
        <h2>Patient Self Registration</h2>
        <p>Create your patient account and reuse the same login whenever you visit again.</p>

        <div class="info-box">
            <h3>What happens after registration?</h3>
            <ul>
                <li>Your login account will be created.</li>
                <li>Your patient profile will be linked to your login.</li>
                <li>You can view appointments, treatments and bills after login.</li>
            </ul>
        </div>
    </div>

    <div class="register-card">

        <h2>Create Patient Account</h2>
        <p class="subtitle">Enter login and patient details below.</p>

        <c:if test="${not empty errorMessage}">
            <div class="error-box">
                    ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register/patient/save" method="post">

            <div class="form-grid">

                <div class="form-group">
                    <label>Username</label>
                    <input type="text"
                           name="username"
                           value="${patientRegistrationDto.username}"
                           placeholder="Choose username"
                           required>
                </div>

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text"
                           name="name"
                           value="${patientRegistrationDto.name}"
                           placeholder="Patient full name"
                           required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password"
                           name="password"
                           placeholder="Create password"
                           required>
                </div>

                <div class="form-group">
                    <label>Confirm Password</label>
                    <input type="password"
                           name="confirmPassword"
                           placeholder="Confirm password"
                           required>
                </div>

                <div class="form-group">
                    <label>Date of Birth</label>
                    <input type="date"
                           name="dateOfBirth"
                           value="${patientRegistrationDto.dateOfBirth}">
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
                    <input type="text"
                           name="contactNumber"
                           value="${patientRegistrationDto.contactNumber}"
                           placeholder="Contact number"
                           required>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <input type="email"
                           name="email"
                           value="${patientRegistrationDto.email}"
                           placeholder="Email address">
                </div>

                <div class="form-group">
                    <label>Blood Group</label>
                    <input type="text"
                           name="bloodGroup"
                           value="${patientRegistrationDto.bloodGroup}"
                           placeholder="Example: O+">
                </div>

                <div class="form-group">
                    <label>Address</label>
                    <input type="text"
                           name="address"
                           value="${patientRegistrationDto.address}"
                           placeholder="Address">
                </div>

                <div class="form-group full-width">
                    <label>Medical History</label>
                    <input type="text"
                           name="medicalHistory"
                           value="${patientRegistrationDto.medicalHistory}"
                           placeholder="Allergies, BP, diabetes, etc.">
                </div>

            </div>

            <button type="submit">Create Account</button>

            <div class="login-link">
                Already registered?
                <a href="${pageContext.request.contextPath}/login">Back to Login</a>
            </div>

        </form>

    </div>

</div>

</body>
</html>