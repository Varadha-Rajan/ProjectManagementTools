<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
    <style>
@import url('https://fonts.googleapis.com/css2?family=Cinzel:wght@400;600;700&family=Montserrat:wght@300;400;500&display=swap');

:root {
  --royal-gold: #D4AF37;
  --royal-purple: #4B0082;
  --deep-purple: #2D0066;
  --light-gold: #F0E68C;
  --dark-burgundy: #800020;
  --cream: #F5F5DC;
}

body {
  font-family: 'Montserrat', sans-serif;
  background: 
    linear-gradient(135deg, rgba(75, 0, 130, 0.85) 0%, rgba(45, 0, 102, 0.9) 100%),
    url('https://images.unsplash.com/photo-1552664730-d307ca884978?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') center/cover;
  min-height: 100vh;
  margin: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
  overflow: hidden;
}

body::before {
  content: "";
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: 
    radial-gradient(circle at 20% 80%, rgba(212, 175, 55, 0.1) 0%, transparent 50%),
    radial-gradient(circle at 80% 20%, rgba(212, 175, 55, 0.1) 0%, transparent 50%),
    radial-gradient(circle at 40% 40%, rgba(128, 0, 32, 0.1) 0%, transparent 50%);
  z-index: -1;
}

.form-box {
  width: 420px;
  margin: 20px;
  background: rgba(245, 245, 220, 0.95);
  padding: 40px 35px;
  border-radius: 15px;
  box-shadow: 
    0 15px 35px rgba(0, 0, 0, 0.3),
    0 0 0 1px rgba(212, 175, 55, 0.3),
    0 0 30px rgba(212, 175, 55, 0.2);
  position: relative;
  backdrop-filter: blur(10px);
  border: 1px solid var(--royal-gold);
}

.form-box::before {
  content: "";
  position: absolute;
  top: -2px;
  left: -2px;
  right: -2px;
  bottom: -2px;
  background: linear-gradient(45deg, var(--royal-gold), var(--royal-purple), var(--dark-burgundy), var(--royal-gold));
  border-radius: 17px;
  z-index: -1;
  animation: royalGlow 3s ease-in-out infinite alternate;
}

@keyframes royalGlow {
  0% {
    opacity: 0.7;
    filter: hue-rotate(0deg);
  }
  100% {
    opacity: 1;
    filter: hue-rotate(45deg);
  }
}

h2 {
  font-family: 'Cinzel', serif;
  text-align: center;
  color: var(--deep-purple);
  margin-bottom: 30px;
  font-size: 2.2rem;
  font-weight: 700;
  text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
  position: relative;
  padding-bottom: 15px;
}

h2::after {
  content: "";
  position: absolute;
  bottom: 0;
  left: 50%;
  transform: translateX(-50%);
  width: 80px;
  height: 3px;
  background: linear-gradient(to right, var(--royal-gold), var(--dark-burgundy), var(--royal-gold));
  border-radius: 2px;
}

input, select {
  width: 100%;
  padding: 14px 16px;
  margin: 12px 0;
  border: 2px solid rgba(212, 175, 55, 0.3);
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.9);
  font-family: 'Montserrat', sans-serif;
  font-size: 15px;
  transition: all 0.3s ease;
  box-sizing: border-box;
}

input:focus, select:focus {
  outline: none;
  border-color: var(--royal-gold);
  box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.2);
  background: white;
}

input::placeholder {
  color: #888;
}

select {
  appearance: none;
  background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%234B0082' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
  background-repeat: no-repeat;
  background-position: right 16px center;
  background-size: 16px;
}

button {
  width: 100%;
  padding: 16px;
  margin: 20px 0 15px;
  background: linear-gradient(135deg, var(--royal-purple), var(--deep-purple));
  color: white;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-family: 'Cinzel', serif;
  font-size: 18px;
  font-weight: 600;
  letter-spacing: 1px;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(75, 0, 130, 0.3);
  position: relative;
  overflow: hidden;
}

button::before {
  content: "";
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: 0.5s;
}

button:hover {
  background: linear-gradient(135deg, var(--deep-purple), var(--royal-purple));
  box-shadow: 0 6px 20px rgba(75, 0, 130, 0.5);
  transform: translateY(-2px);
}

button:hover::before {
  left: 100%;
}

button:active {
  transform: translateY(0);
}

.error {
  color: #B22222;
  text-align: center;
  background: rgba(178, 34, 34, 0.1);
  padding: 12px;
  border-radius: 6px;
  margin-bottom: 15px;
  border-left: 4px solid #B22222;
  font-weight: 500;
}

p {
  text-align: center;
  margin-top: 20px;
  color: var(--deep-purple);
}

a {
  color: var(--royal-purple);
  text-decoration: none;
  font-weight: 500;
  transition: all 0.3s ease;
  position: relative;
}

a::after {
  content: "";
  position: absolute;
  bottom: -2px;
  left: 0;
  width: 0;
  height: 1px;
  background: var(--royal-gold);
  transition: width 0.3s ease;
}

a:hover {
  color: var(--dark-burgundy);
}

a:hover::after {
  width: 100%;
}

/* Royal decorative elements - Removed the corner diamonds */
/* .form-box::after and .form-box::before removed */
</style>
</head>
<body>
<div class="form-box">
    <h2>Register</h2>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="${pageContext.request.contextPath}/register" method="post">
        <input type="text" name="username" placeholder="Username" required />
        <input type="email" name="email" placeholder="Email" required />
        <input type="text" name="fullName" placeholder="Full Name" required />
        <input type="password" name="password" placeholder="Password" required />
        <select name="role">
            <option value="USER">User</option>
            <option value="MANAGER">Manager</option>
            <option value="ADMIN">Admin</option>
        </select>
        <button type="submit">Register</button>
    </form>

    <p style="text-align:center;">
        <a href="${pageContext.request.contextPath}/login">Already have an account? Login</a>
    </p>
</div>
</body>
</html>
