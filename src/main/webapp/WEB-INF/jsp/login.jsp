<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hospital Management System</title>

    <link rel="stylesheet" href="/css/login.css">
</head>
<body>

<div class="login-container">

    <div class="brand-section">
        <h1>HMS</h1>
        <h2>Hospital Management System</h2>
        <p>Manage Patients, Doctors, Appointments & Billing</p>
    </div>

    <div class="login-card">

        <h2>Sign In</h2>

        <form action="/authenticate" method="post">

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

    </div>

</div>

</body>
</html>