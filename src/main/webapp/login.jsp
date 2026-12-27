<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Customer Login | FixNear</title>
<link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,700&family=DM+Sans:opsz,wght@9..40,400;9..40,500;9..40,700&display=swap" rel="stylesheet">
<style>
:root {
    color-scheme: light dark;
    --page: #eaeff8; --card: #ffffff; --ink: #10233f; --muted: #5b6b85;
    --line: #cfd8e8; --blue: #1f4fd8; --blue-dark: #173ca8; --yellow: #ffb81c;
}
@media (prefers-color-scheme: dark) {
    :root { --page: #0a1426; --card: #122039; --ink: #eef3fc; --muted: #a3b2cc;
            --line: #30415f; --blue: #3d6cf0; --blue-dark: #2f5bd8; }
    .foot a, .toggle { color: #9db8ff !important; }
}
* { box-sizing: border-box; margin: 0; padding: 0; }
body {
    min-height: 100vh; display: grid; place-items: center; padding: 24px;
    background: var(--page); color: var(--ink);
    font-family: "DM Sans", system-ui, sans-serif;
}
.shell {
    width: 100%; max-width: 940px; min-height: 580px; display: grid;
    grid-template-columns: 1fr 1fr; background: var(--card);
    border-radius: 24px; overflow: hidden;
    box-shadow: 0 30px 70px -30px rgba(16, 35, 63, .45);
}
h1, h2, .brand { font-family: "Bricolage Grotesque", system-ui, sans-serif; }

/* Left panel: rings show "help within reach" */
.side {
    position: relative; overflow: hidden; padding: 44px;
    display: flex; flex-direction: column; justify-content: space-between;
    color: #fff;
    background: repeating-radial-gradient(circle at 78% 40%,
        transparent 0 46px, rgba(255,255,255,.09) 46px 48px), #14307a;
}
.brand { font-size: 1.6rem; }
.pin {
    position: absolute; left: 78%; top: 40%; width: 46px; height: 46px;
    background: var(--yellow); border-radius: 50% 50% 50% 0;
    transform: translate(-50%, -120%) rotate(-45deg);
}
.pin::after {
    content: ""; position: absolute; inset: 14px;
    background: #14307a; border-radius: 50%;
}
.side h1 { font-size: 2.6rem; line-height: 1.08; margin-bottom: 14px; }
.side p { color: #cbd8ff; line-height: 1.6; max-width: 32ch; }

/* Form */
.main { padding: 56px 48px; align-self: center; }
h2 { font-size: 2rem; margin-bottom: 6px; }
.sub { color: var(--muted); margin-bottom: 28px; }
.error {
    padding: 12px 14px; margin-bottom: 20px; border-radius: 10px;
    background: #fdecec; border: 1px solid #f3b4b4; color: #8f1d1d;
}
label { display: block; font-weight: 500; margin-bottom: 8px; }
.field { margin-bottom: 20px; position: relative; }
input {
    width: 100%; height: 52px; padding: 0 16px; font: inherit;
    color: var(--ink); background: transparent;
    border: 1.5px solid var(--line); border-radius: 12px;
    transition: border-color .15s, box-shadow .15s;
}
input:focus {
    outline: none; border-color: var(--blue);
    box-shadow: 0 0 0 4px rgba(31, 79, 216, .18);
}
#password { padding-right: 72px; }
.toggle {
    position: absolute; right: 8px; bottom: 8px; height: 36px; padding: 0 10px;
    border: 0; background: none; cursor: pointer;
    font: inherit; font-weight: 700; color: var(--blue);
}
.submit {
    width: 100%; height: 52px; margin-top: 8px; border: 0; border-radius: 12px;
    background: var(--blue); color: #fff; font: inherit; font-weight: 700;
    cursor: pointer; transition: background .15s;
}
.submit:hover { background: var(--blue-dark); }
button:focus-visible, a:focus-visible { outline: 3px solid var(--yellow); outline-offset: 2px; }
.foot { margin-top: 26px; text-align: center; color: var(--muted); }
.foot a { color: var(--blue); font-weight: 700; }

@media (max-width: 760px) {
    .shell { grid-template-columns: 1fr; max-width: 440px; min-height: 0; }
    .side { padding: 28px; gap: 28px; }
    .side h1 { font-size: 1.8rem; }
    .side p, .pin { display: none; }
    .main { padding: 32px 26px; }
}
</style>
</head>
<body>
<main class="shell">

    <section class="side">
        <div class="brand">FixNear</div>
        <span class="pin" aria-hidden="true"></span>
        <div>
            <h1>Help is closer than you think.</h1>
            <p>Sign in to find trusted repair services near you.</p>
        </div>
    </section>

    <section class="main">
        <h2>Welcome back</h2>
        <p class="sub">Log in to your customer account.</p>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="error" role="alert">${errorMessage}</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="field">
                <label for="email">Email address</label>
                <input type="email" id="email" name="email"
                       placeholder="you@example.com" autocomplete="email" required>
            </div>

            <div class="field">
                <label for="password">Password</label>
                <input type="password" id="password" name="password"
                       placeholder="Enter your password" autocomplete="current-password" required>
                <button type="button" class="toggle" id="toggle"
                        aria-controls="password">Show</button>
            </div>

            <button type="submit" class="submit">Log in</button>
        </form>

        <p class="foot">
            New to FixNear?
            <a href="${pageContext.request.contextPath}/customer-register.jsp">Create an account</a>
        </p>
    </section>

</main>
<script>
    var toggle = document.getElementById("toggle");
    var password = document.getElementById("password");
    toggle.addEventListener("click", function () {
        var hidden = password.type === "password";
        password.type = hidden ? "text" : "password";
        toggle.textContent = hidden ? "Hide" : "Show";
    });
</script>
</body>
</html>
