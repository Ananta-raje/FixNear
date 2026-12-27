<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sign In | FixNear</title>

<style>
:root {
	--primary: #4f46e5;
	--primary-dark: #4338ca;
	--primary-light: #eef2ff;
	--dark: #111827;
	--text: #374151;
	--muted: #6b7280;
	--border: #e5e7eb;
	--background: #f8fafc;
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	font-family: Arial, Helvetica, sans-serif;
	background: var(--background);
	color: var(--text);
}

.login-wrapper {
	min-height: 100vh;
	display: grid;
	grid-template-columns: 1fr 1fr;
}

/* LEFT BRAND PANEL */
.brand-panel {
	background: #172554;
	color: white;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	padding: 55px 60px;
	position: relative;
	overflow: hidden;
}

.brand-panel::before, .brand-panel::after {
	content: "";
	position: absolute;
	border: 1px solid rgba(255, 255, 255, 0.09);
	border-radius: 50%;
	pointer-events: none;
}

.brand-panel::before {
	width: 500px;
	height: 500px;
	right: -180px;
	top: 15%;
}

.brand-panel::after {
	width: 350px;
	height: 350px;
	right: -105px;
	top: 23%;
}

.brand-logo {
	display: flex;
	align-items: center;
	gap: 12px;
	text-decoration: none;
	color: white;
	font-size: 27px;
	font-weight: 800;
	position: relative;
	z-index: 2;
}

.logo-icon {
	width: 43px;
	height: 43px;
	display: grid;
	place-items: center;
	background: #6366f1;
	border-radius: 12px;
	font-size: 23px;
}

.brand-content {
	max-width: 480px;
	position: relative;
	z-index: 2;
}

.brand-badge {
	display: inline-block;
	padding: 9px 14px;
	background: rgba(255, 255, 255, 0.1);
	border: 1px solid rgba(255, 255, 255, 0.13);
	border-radius: 30px;
	color: #c7d2fe;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 28px;
}

.brand-content h1 {
	font-size: clamp(35px, 4vw, 49px);
	font-weight: 800;
	line-height: 1.2;
	letter-spacing: -1.5px;
	margin-bottom: 22px;
}

.brand-content h1 span {
	color: #a5b4fc;
}

.brand-content p {
	color: #cbd5e1;
	font-size: 15px;
	line-height: 1.8;
	max-width: 420px;
}

.brand-features {
	margin-top: 38px;
	display: flex;
	flex-direction: column;
	gap: 19px;
}

.feature-item {
	display: flex;
	align-items: center;
	gap: 13px;
	color: #e2e8f0;
	font-size: 14px;
}

.feature-icon {
	width: 30px;
	height: 30px;
	display: grid;
	place-items: center;
	border-radius: 8px;
	background: rgba(255, 255, 255, 0.12);
	color: #a5b4fc;
	font-weight: bold;
}

.brand-footer {
	color: #94a3b8;
	font-size: 12px;
	position: relative;
	z-index: 2;
}

/* RIGHT LOGIN PANEL */
.form-panel {
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 45px 30px;
	background: white;
}

.login-container {
	width: 100%;
	max-width: 420px;
}

/* FORM HEADING */
.form-heading {
	margin-bottom: 32px;
}

.form-heading h2 {
	font-size: 32px;
	font-weight: 800;
	color: var(--dark);
	letter-spacing: -1px;
	margin-bottom: 10px;
}

.form-heading p {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.6;
}

/* ERROR MESSAGE */
.error-message {
	display: flex;
	align-items: flex-start;
	gap: 10px;
	padding: 13px 15px;
	margin-bottom: 22px;
	background: #fef2f2;
	border: 1px solid #fecaca;
	border-radius: 10px;
	color: #b91c1c;
	font-size: 13px;
	line-height: 1.5;
}

/* FORM FIELDS */
.form-group {
	margin-bottom: 22px;
}

.form-group label {
	display: block;
	color: var(--dark);
	font-size: 13px;
	font-weight: 700;
	margin-bottom: 9px;
}

.input-wrapper {
	position: relative;
}

.input-icon {
	position: absolute;
	left: 16px;
	top: 50%;
	transform: translateY(-50%);
	color: #9ca3af;
	font-size: 17px;
	pointer-events: none;
}

.form-control {
	width: 100%;
	height: 53px;
	padding: 0 48px;
	background: white;
	border: 1px solid var(--border);
	border-radius: 10px;
	font-family: inherit;
	font-size: 14px;
	color: var(--dark);
	outline: none;
	transition: 0.2s;
}

.form-control::placeholder {
	color: #9ca3af;
}

.form-control:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 4px rgba(79, 70, 229, 0.1);
}

/* PASSWORD TOGGLE */
.password-toggle {
	position: absolute;
	right: 14px;
	top: 50%;
	transform: translateY(-50%);
	background: none;
	border: none;
	color: var(--primary);
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
	padding: 5px;
}

.password-toggle:hover {
	color: var(--primary-dark);
}

/* LOGIN BUTTON */
.login-button {
	width: 100%;
	height: 53px;
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 10px;
	margin-top: 8px;
	background: var(--primary);
	border: none;
	border-radius: 10px;
	color: white;
	font-family: inherit;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.2s;
}

.login-button:hover {
	background: var(--primary-dark);
	box-shadow: 0 7px 18px rgba(79, 70, 229, 0.2);
}

/* DIVIDER */
.divider {
	display: flex;
	align-items: center;
	gap: 14px;
	margin: 30px 0;
	color: #9ca3af;
	font-size: 11px;
	font-weight: 700;
}

.divider::before, .divider::after {
	content: "";
	flex: 1;
	height: 1px;
	background: var(--border);
}

/* REGISTRATION LINKS */
.register-section {
	text-align: center;
}

.register-section>p {
	color: var(--muted);
	font-size: 13px;
	margin-bottom: 17px;
}

.register-links {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 12px;
}

.register-link {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
	padding: 14px 9px;
	border: 1px solid var(--border);
	border-radius: 10px;
	text-decoration: none;
	color: var(--dark);
	font-size: 12px;
	font-weight: 700;
	transition: 0.2s;
}

.register-link:hover {
	border-color: var(--primary);
	background: var(--primary-light);
	color: var(--primary);
}

.register-icon {
	font-size: 16px;
}

/* SECURITY NOTE */
.security-note {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 7px;
	margin-top: 32px;
	color: #9ca3af;
	font-size: 11px;
}

.security-icon {
	color: #15803d;
}

/* RESPONSIVE */
@media ( max-width : 900px) {
	.brand-panel {
		padding: 40px;
	}
	.brand-content h1 {
		font-size: 37px;
	}
}

@media ( max-width : 700px) {
	.login-wrapper {
		grid-template-columns: 1fr;
	}
	.brand-panel {
		padding: 25px 28px;
		min-height: 230px;
	}
	.brand-content {
		margin-top: 35px;
	}
	.brand-content h1 {
		font-size: 31px;
	}
	.brand-content p, .brand-features, .brand-footer, .brand-panel::before,
		.brand-panel::after {
		display: none;
	}
	.form-panel {
		padding: 40px 24px;
		align-items: flex-start;
	}
	.form-heading h2 {
		font-size: 28px;
	}
}

@media ( max-width : 380px) {
	.register-links {
		grid-template-columns: 1fr;
	}
}
</style>

</head>

<body>

	<div class="login-wrapper">

		<!-- LEFT BRAND PANEL -->

		<section class="brand-panel">

			<a href="${pageContext.request.contextPath}/index.jsp"
				class="brand-logo"> <span class="logo-icon">&#9733;</span>
				FixNear

			</a>

			<div class="brand-content">

				<div class="brand-badge">YOUR LOCAL SERVICES PLATFORM</div>

				<h1>
					Your everyday services, <span>made simpler.</span>
				</h1>

				<p>Find trusted local professionals, book services, and manage
					everything from one convenient place.</p>

				<div class="brand-features">

					<div class="feature-item">
						<span class="feature-icon">&#10003;</span> Verified service
						professionals
					</div>

					<div class="feature-item">
						<span class="feature-icon">&#10003;</span> Convenient service
						bookings
					</div>

					<div class="feature-item">
						<span class="feature-icon">&#10003;</span> Secure account access
					</div>

				</div>

			</div>

			<div class="brand-footer">&copy; 2026 FixNear. All rights
				reserved.</div>

		</section>

		<!-- RIGHT LOGIN FORM -->

		<section class="form-panel">

			<div class="login-container">

				<div class="form-heading">
					<h2>Welcome back!</h2>
					<p>Sign in to your account to continue.</p>
				</div>

				<!-- ERROR MESSAGE -->

				<c:if test="${not empty requestScope.errorMessage}">
					<div class="error-message" role="alert">
						<span>&#9888;</span> <span> <c:out
								value="${requestScope.errorMessage}" />
						</span>
					</div>
				</c:if>

				<!-- LOGIN FORM -->

				<form action="${pageContext.request.contextPath}/login"
					method="post">

					<div class="form-group">

						<label for="email">Email Address</label>

						<div class="input-wrapper">

							<span class="input-icon">&#9993;</span> <input type="email"
								id="email" name="email" class="form-control"
								placeholder="Enter your email address" autocomplete="username"
								required>

						</div>

					</div>

					<div class="form-group">

						<label for="password">Password</label>

						<div class="input-wrapper">

							<span class="input-icon">&#128274;</span> <input type="password"
								id="password" name="password" class="form-control"
								placeholder="Enter your password"
								autocomplete="current-password" required>

							<button type="button" class="password-toggle" id="togglePassword"
								aria-label="Show password">Show</button>

						</div>

					</div>

					<button type="submit" class="login-button">
						Sign In <span>&#8594;</span>
					</button>

				</form>

				<div class="divider">NEW TO FIXNEAR?</div>

				<!-- REGISTRATION LINKS -->

				<div class="register-section">

					<p>Create an account to get started.</p>

					<div class="register-links">

						<a href="${pageContext.request.contextPath}/customer-register.jsp"
							class="register-link"> <span class="register-icon">&#128100;</span>
							Customer

						</a> <a
							href="${pageContext.request.contextPath}/provider-register.jsp"
							class="register-link"> <span class="register-icon">&#128188;</span>
							Service Provider

						</a>

					</div>

				</div>

				<div class="security-note">
					<span class="security-icon">&#128274;</span> Your account access is
					protected.
				</div>

			</div>

		</section>

	</div>

	<!-- PASSWORD VISIBILITY -->

	<script>
		document.addEventListener("DOMContentLoaded", function() {

			const togglePassword = document.getElementById("togglePassword");
			const passwordInput = document.getElementById("password");

			if (togglePassword && passwordInput) {

				togglePassword.addEventListener("click", function() {

					const isPassword = passwordInput.type === "password";

					passwordInput.type = isPassword ? "text" : "password";

					togglePassword.textContent = isPassword ? "Hide" : "Show";

					togglePassword.setAttribute("aria-label",
							isPassword ? "Hide password" : "Show password");

				});

			}

		});
	</script>

</body>
</html>