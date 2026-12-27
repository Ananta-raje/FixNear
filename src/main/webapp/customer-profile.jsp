<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
// Check whether customer is logged in
if (session.getAttribute("userId") == null || !"CUSTOMER".equals(session.getAttribute("role"))) {

    response.sendRedirect(request.getContextPath() + "/login.jsp");

    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Profile | FixNear</title>
<link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,700&family=DM+Sans:opsz,wght@9..40,400;9..40,500;9..40,700&display=swap" rel="stylesheet">
<style>
:root {
    color-scheme: light dark;
    --page: #eaeff8; --card: #ffffff; --ink: #10233f; --muted: #5b6b85;
    --line: #cfd8e8; --blue: #1f4fd8; --accent: #1f4fd8; --yellow: #ffb81c;
}
@media (prefers-color-scheme: dark) {
    :root { --page: #0a1426; --card: #122039; --ink: #eef3fc; --muted: #a3b2cc;
            --line: #30415f; --blue: #3d6cf0; --accent: #9db8ff; }
}
* { box-sizing: border-box; margin: 0; padding: 0; }
body {
    min-height: 100vh; background: var(--page); color: var(--ink);
    font-family: "DM Sans", system-ui, sans-serif; line-height: 1.5;
}
h1, h2, .brand { font-family: "Bricolage Grotesque", system-ui, sans-serif; }
.wrap { width: min(1080px, 100% - 40px); margin: 0 auto; }

header { background: var(--card); border-bottom: 1px solid var(--line); }
header .wrap {
    min-height: 70px; display: flex; align-items: center;
    justify-content: space-between; gap: 16px; flex-wrap: wrap; padding: 12px 0;
}
.brand { font-size: 1.5rem; color: var(--accent); }
.user { display: flex; align-items: center; gap: 16px; }
.logout {
    color: var(--ink); text-decoration: none; font-weight: 700;
    border: 1.5px solid var(--line); border-radius: 10px; padding: 8px 16px;
}
.logout:hover { border-color: var(--blue); }

.panel {
    max-width: 760px; margin: 32px auto 40px; background: var(--card);
    border: 1px solid var(--line); border-top: 5px solid var(--yellow);
    border-radius: 20px; padding: 36px;
}
h1 { font-family: "Bricolage Grotesque", system-ui, sans-serif; font-size: 2rem; }
.sub { color: var(--muted); margin-bottom: 28px; }
.note { padding: 12px 14px; margin-bottom: 20px; border-radius: 10px; border: 1px solid; }
.success { background: #e7f6ec; border-color: #a8dbb8; color: #17602f; }
.error { background: #fdecec; border-color: #f3b4b4; color: #8f1d1d; }
.fields { display: grid; grid-template-columns: repeat(6, 1fr); gap: 18px; }
.half { grid-column: span 3; }
.third { grid-column: span 2; }
.full { grid-column: 1 / -1; }
label { display: block; font-weight: 500; margin-bottom: 8px; }
input, textarea {
    width: 100%; padding: 13px 16px; font: inherit; color: var(--ink);
    background: transparent; border: 1.5px solid var(--line); border-radius: 12px;
}
textarea { resize: vertical; }
input:focus, textarea:focus {
    outline: none; border-color: var(--blue); box-shadow: 0 0 0 4px rgba(31, 79, 216, .18);
}
input[readonly] { background: var(--page); color: var(--muted); }
.hint { font-size: .9rem; color: var(--muted); margin-top: 6px; }
.actions { display: flex; justify-content: space-between; gap: 12px; flex-wrap: wrap; margin-top: 28px; }
.btn {
    font: inherit; font-weight: 700; text-decoration: none; cursor: pointer;
    padding: 13px 22px; border-radius: 12px; border: 1.5px solid var(--line);
    background: transparent; color: var(--ink);
}
.btn.save { background: var(--blue); border-color: var(--blue); color: #fff; }
.btn.save:hover { filter: brightness(.9); }
a:focus-visible, button:focus-visible { outline: 3px solid var(--yellow); outline-offset: 2px; }

@media (max-width: 640px) {
    .panel { padding: 24px 20px; }
    .half, .third { grid-column: 1 / -1; }
}
</style>
</head>
<body>

<header>
    <div class="wrap">
        <div class="brand">FixNear</div>
        <div class="user">
            <span>Welcome, <strong>${sessionScope.fullName}</strong></span>
            <a href="${pageContext.request.contextPath}/logout" class="logout">Log out</a>
        </div>
    </div>
</header>

<main class="wrap">
    <section class="panel">
        <h1>My profile</h1>
        <p class="sub">View and update your personal information.</p>

        <% if ("updated".equals(request.getParameter("success"))) { %>
            <div class="note success" role="status">Profile updated successfully!</div>
        <% } %>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="note error" role="alert">${errorMessage}</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/profile" method="post">
            <div class="fields">
            <div class="half">
                <label for="fullName">Full name</label>
                <input type="text" id="fullName" name="fullName" value="${profile.fullName}"
                       maxlength="100" autocomplete="name" required>
            </div>
            <div class="half">
                <label for="mobile">Mobile number</label>
                <input type="text" id="mobile" name="mobile" value="${profile.mobile}"
                       pattern="[0-9]{10}" maxlength="10" inputmode="numeric" title="Enter exactly 10 digits" required>
            </div>
            <div class="full">
                <label for="email">Email address</label>
                <input type="email" id="email" value="${profile.email}" aria-describedby="hint" readonly>
                <p class="hint" id="hint">Your email address can’t be changed here.</p>
            </div>
            <div class="full">
                <label for="address">Address</label>
                <textarea id="address" name="address" rows="2" maxlength="255"
                          required>${profile.address}</textarea>
            </div>
            <div class="third">
                <label for="city">City</label>
                <input type="text" id="city" name="city" value="${profile.city}"
                       maxlength="100" required>
            </div>
            <div class="third">
                <label for="state">State</label>
                <input type="text" id="state" name="state" value="${profile.state}"
                       maxlength="100" required>
            </div>
            <div class="third">
                <label for="pincode">Pincode</label>
                <input type="text" id="pincode" name="pincode" value="${profile.pincode}"
                       pattern="[0-9]{6}" maxlength="6" inputmode="numeric" title="Enter exactly 6 digits" required>
            </div>
            </div>

            <div class="actions">
                <a href="${pageContext.request.contextPath}/customer-dashboard.jsp" class="btn">Back to dashboard</a>
                <button type="submit" class="btn save">Update profile</button>
            </div>
        </form>
    </section>
</main>

</body>
</html>
