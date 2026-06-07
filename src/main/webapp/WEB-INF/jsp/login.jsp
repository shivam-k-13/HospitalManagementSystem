<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Management System</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>

<div class="login-container">

    <div class="brand-section">
        <h1>HMS</h1>
        <h2>Hospital Management System</h2>
        <p>Manage Patients, Doctors, Appointments &amp; Billing</p>
    </div>

    <div class="login-card">

        <h2>Sign In</h2>

        <c:if test="${param.registered == 'true'}">
            <div class="success-message">
                Patient account created successfully. Please login.
            </div>
        </c:if>

        <c:if test="${param.error == 'true'}">
            <div class="error-message">
                Invalid username or password.
            </div>
        </c:if>

        <c:if test="${param.logout == 'true'}">
            <div class="success-message">
                You have been logged out successfully.
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/authenticate" method="post">

            <div class="form-group">
                <input type="text"
                       name="username"
                       placeholder="Username"
                       required>
            </div>

            <div class="form-group">
                <input type="password"
                       name="password"
                       placeholder="Password"
                       required>
            </div>

            <div class="remember-me">
                <input type="checkbox" id="remember">
                <label for="remember">Remember Me</label>
            </div>

            <button type="submit">
                Login
            </button>

        </form>

        <div class="register-link">
            <p>New patient?</p>
            <a href="${pageContext.request.contextPath}/register/patient">
                Create Patient Account
            </a>
        </div>

    </div>

</div>

</body>
</html>