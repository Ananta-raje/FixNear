<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Customer Account | FixNear</title>

<style>
:root {
	--primary: #4f46e5;
	--primary-dark: #4338ca;
	--dark: #111827;
	--text: #374151;
	--muted: #6b7280;
	--border: #e5e7eb;
	--light: #f8fafc;
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	font-family: Arial, Helvetica, sans-serif;
	background: var(--light);
	color: var(--text);
}

.register-wrapper {
	min-height: 100vh;
	display: grid;
	grid-template-columns: 0.9fr 1.1fr;
}

/* LEFT BRAND PANEL */
.brand-panel {
	background: #172554;
	color: white;
	padding: 48px 55px;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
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
	right: -230px;
	top: 15%;
}

.brand-panel::after {
	width: 350px;
	height: 350px;
	right: -155px;
	top: 24%;
}

.brand-logo {
	display: inline-flex;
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
	max-width: 460px;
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
	font-size: 12px;
	font-weight: 700;
	margin-bottom: 25px;
}

.brand-content h1 {
	font-size: clamp(34px, 4vw, 48px);
	line-height: 1.2;
	letter-spacing: -1.5px;
	margin-bottom: 20px;
}

.brand-content h1 span {
	color: #a5b4fc;
}

.brand-content>p {
	color: #cbd5e1;
	font-size: 15px;
	line-height: 1.8;
	max-width: 400px;
}

.benefits {
	display: flex;
	flex-direction: column;
	gap: 19px;
	margin-top: 38px;
}

.benefit {
	display: flex;
	align-items: center;
	gap: 13px;
	color: #e2e8f0;
	font-size: 14px;
}

.benefit-icon {
	width: 30px;
	height: 30px;
	display: grid;
	place-items: center;
	background: rgba(255, 255, 255, 0.12);
	border-radius: 8px;
	color: #a5b4fc;
	font-size: 16px;
}

.brand-footer {
	color: #94a3b8;
	font-size: 12px;
	position: relative;
	z-index: 2;
}

/* RIGHT FORM PANEL */
.form-panel {
	background: white;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 40px 30px;
}

.register-container {
	width: 100%;
	max-width: 440px;
}

.form-heading {
	margin-bottom: 28px;
}

.form-heading h2 {
	color: var(--dark);
	font-size: 30px;
	letter-spacing: -1px;
	margin-bottom: 8px;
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
	margin-bottom: 20px;
	background: #fef2f2;
	border: 1px solid #fecaca;
	border-radius: 10px;
	color: #b91c1c;
	font-size: 13px;
	line-height: 1.5;
}

/* FORM FIELDS */
.form-group {
	margin-bottom: 17px;
}

.form-group label {
	display: block;
	margin-bottom: 8px;
	color: var(--dark);
	font-size: 13px;
	font-weight: 700;
}

.input-wrapper {
	position: relative;
}

.input-icon {
	position: absolute;
	left: 15px;
	top: 50%;
	transform: translateY(-50%);
	color: #9ca3af;
	font-size: 17px;
	pointer-events: none;
}

.form-control {
	width: 100%;
	height: 51px;
	padding: 0 45px;
	border: 1px solid var(--border);
	border-radius: 9px;
	background: white;
	color: var(--dark);
	font-family: inherit;
	font-size: 13px;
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

.password-toggle {
	position: absolute;
	right: 13px;
	top: 50%;
	transform: translateY(-50%);
	background: none;
	border: none;
	color: var(--primary);
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
}

.hint {
	color: var(--muted);
	font-size: 11px;
	margin-top: 6px;
}

/* SUBMIT BUTTON */
.register-button {
	width: 100%;
	height: 52px;
	margin-top: 7px;
	border: none;
	border-radius: 9px;
	background: var(--primary);
	color: white;
	font-family: inherit;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.2s;
}

.register-button:hover {
	background: var(--primary-dark);
	box-shadow: 0 7px 18px rgba(79, 70, 229, 0.2);
}

/* LOGIN LINK */
.login-link {
	margin-top: 24px;
	text-align: center;
	font-size: 13px;
	color: var(--muted);
}

.login-link a {
	color: var(--primary);
	text-decoration: none;
	font-weight: 700;
}

.login-link a:hover {
	text-decoration: underline;
}

.security-note {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 7px;
	margin-top: 25px;
	color: #9ca3af;
	font-size: 11px;
}

.security-icon {
	color: #16a34a;
}

/* RESPONSIVE */
@media ( max-width : 850px) {
	.register-wrapper {
		grid-template-columns: 0.8fr 1.2fr;
	}
	.brand-panel {
		padding: 35px;
	}
	.brand-content h1 {
		font-size: 35px;
	}
}

@media ( max-width : 700px) {
	.register-wrapper {
		grid-template-columns: 1fr;
	}
	.brand-panel {
		padding: 25px 28px;
		min-height: 230px;
	}
	.brand-content {
		margin-top: 38px;
	}
	.brand-content h1 {
		font-size: 30px;
	}
	.brand-content>p, .benefits, .brand-footer, .brand-panel::before,
		.brand-panel::after {
		display: none;
	}
	.form-panel {
		padding: 38px 24px;
		align-items: flex-start;
	}
	.form-heading h2 {
		font-size: 27px;
	}
}
</style>

</head>

<body>

	<div class="register-wrapper">

		<!-- BRAND PANEL -->

		<section class="brand-panel">

			<a href="${pageContext.request.contextPath}/index.jsp"
				class="brand-logo"> <span class="logo-icon">&#9733;</span>
				FixNear

			</a>

			<div class="brand-content">

				<div class="brand-badge">CUSTOMER REGISTRATION</div>

				<h1>
					Good service starts <span>right here.</span>
				</h1>

				<p>Create your account and discover local professionals for your
					everyday home service needs.</p>

				<div class="benefits">

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Discover verified
						professionals
					</div>

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Book services
						conveniently
					</div>

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Keep track of your
						bookings
					</div>

				</div>

			</div>

			<div class="brand-footer">&copy; 2026 FixNear. All rights
				reserved.</div>

		</section>

		<!-- REGISTRATION FORM -->

		<section class="form-panel">

			<div class="register-container">

				<div class="form-heading">
					<h2>Create your account</h2>
					<p>Enter your details to get started with FixNear.</p>
				</div>

				<!-- ERROR MESSAGE -->

				<c:if test="${not empty requestScope.errorMessage}">
					<div class="error-message" role="alert">
						<span>&#9888;</span> <span> <c:out
								value="${requestScope.errorMessage}" />
						</span>
					</div>
				</c:if>

				<!-- CUSTOMER REGISTRATION FORM -->

				<form action="${pageContext.request.contextPath}/register"
					method="post">

					<div class="form-group">

						<label for="fullName">Full Name</label>

						<div class="input-wrapper">

							<span class="input-icon">&#128100;</span> <input type="text"
								id="fullName" name="fullName" class="form-control"
								maxlength="100" placeholder="Enter your full name"
								autocomplete="name" required>

						</div>

					</div>

					<div class="form-group">

						<label for="email">Email Address</label>

						<div class="input-wrapper">

							<span class="input-icon">&#9993;</span> <input type="email"
								id="email" name="email" class="form-control" maxlength="150"
								placeholder="you@example.com" autocomplete="email" required>

						</div>

					</div>

					<div class="form-group">

						<label for="mobile">Mobile Number</label>

						<div class="input-wrapper">

							<span class="input-icon">&#9742;</span> <input type="tel"
								id="mobile" name="mobile" class="form-control"
								pattern="[0-9]{10}" maxlength="10" inputmode="numeric"
								title="Enter exactly 10 digits"
								placeholder="Enter 10-digit mobile number"
								autocomplete="tel-national" required>

						</div>

					</div>

					<div class="form-group">

						<label for="password">Password</label>

						<div class="input-wrapper">

							<span class="input-icon">&#128274;</span> <input type="password"
								id="password" name="password" class="form-control" minlength="8"
								placeholder="Create a password" autocomplete="new-password"
								aria-describedby="passwordHint" required>

							<button type="button" class="password-toggle" id="togglePassword"
								aria-label="Show password">Show</button>

						</div>

						<p class="hint" id="passwordHint">Use at least 8 characters.</p>

					</div>

					<button type="submit" class="register-button">Create
						Customer Account &#8594;</button>

				</form>

				<div class="login-link">
					Already have an account? <a
						href="${pageContext.request.contextPath}/login.jsp"> Sign In </a>
				</div>

				<div class="security-note">
					<span class="security-icon">&#128274;</span> Your account
					information is protected.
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