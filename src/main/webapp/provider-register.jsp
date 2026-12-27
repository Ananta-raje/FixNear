<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Provider Registration | FixNear</title>

<style>
:root {
	--primary: #4f46e5;
	--primary-dark: #4338ca;
	--dark: #111827;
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
	color: var(--dark);
}

.page-wrapper {
	min-height: 100vh;
	display: grid;
	grid-template-columns: 0.85fr 1.15fr;
} /* LEFT BRAND PANEL */
.brand-panel {
	background: #172554;
	color: white;
	padding: 45px 50px;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	overflow: hidden;
	position: relative;
}

.brand-panel::before, .brand-panel::after {
	content: "";
	position: absolute;
	border: 1px solid rgba(255, 255, 255, .1);
	border-radius: 50%;
}

.brand-panel::before {
	width: 400px;
	height: 400px;
	right: -200px;
	top: 20%;
}

.brand-panel::after {
	width: 300px;
	height: 300px;
	right: -150px;
	top: 28%;
}

.logo {
	color: white;
	text-decoration: none;
	font-size: 28px;
	font-weight: 800;
	position: relative;
	z-index: 1;
}

.logo-box {
	display: inline-grid;
	place-items: center;
	width: 43px;
	height: 43px;
	background: #6366f1;
	border-radius: 11px;
	margin-right: 9px;
	vertical-align: middle;
}

.brand-content {
	position: relative;
	z-index: 1;
	max-width: 440px;
}

.badge {
	display: inline-block;
	padding: 9px 14px;
	border: 1px solid rgba(255, 255, 255, .2);
	border-radius: 30px;
	background: rgba(255, 255, 255, .1);
	color: #c7d2fe;
	font-size: 12px;
	font-weight: 700;
	margin-bottom: 25px;
}

.brand-content h1 {
	font-size: clamp(34px, 4vw, 47px);
	line-height: 1.2;
	letter-spacing: -1.5px;
	margin-bottom: 20px;
}

.brand-content h1 span {
	color: #a5b4fc;
}

.brand-content p {
	color: #cbd5e1;
	font-size: 15px;
	line-height: 1.8;
}

.benefits {
	margin-top: 35px;
}

.benefit {
	display: flex;
	align-items: center;
	gap: 13px;
	margin-bottom: 20px;
	color: #e2e8f0;
	font-size: 14px;
}

.benefit-icon {
	width: 32px;
	height: 32px;
	display: grid;
	place-items: center;
	background: rgba(255, 255, 255, .12);
	border-radius: 9px;
	color: #a5b4fc;
	font-size: 17px;
}

.brand-footer {
	color: #94a3b8;
	font-size: 12px;
	position: relative;
	z-index: 1;
} /* RIGHT FORM PANEL */
.form-panel {
	background: white;
	padding: 40px 30px;
	display: flex;
	justify-content: center;
	align-items: flex-start;
}

.form-container {
	width: 100%;
	max-width: 510px;
	padding: 10px 0;
}

.heading {
	margin-bottom: 25px;
}

.heading h2 {
	font-size: 29px;
	letter-spacing: -1px;
	margin-bottom: 9px;
}

.heading p {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.6;
} /* ERROR MESSAGE */
.error-message {
	padding: 13px 15px;
	margin-bottom: 20px;
	border: 1px solid #fecaca;
	background: #fef2f2;
	color: #b91c1c;
	border-radius: 9px;
	font-size: 13px;
} /* SECTION HEADINGS */
.section-title {
	display: flex;
	align-items: center;
	gap: 10px;
	margin: 22px 0 18px;
	font-size: 14px;
	font-weight: 800;
}

.section-number {
	display: grid;
	place-items: center;
	width: 27px;
	height: 27px;
	border-radius: 8px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 12px;
}

.divider {
	border: 0;
	border-top: 1px solid var(--border);
	margin: 23px 0;
} /* FORM FIELDS */
.form-group {
	margin-bottom: 17px;
}

.form-group label {
	display: block;
	margin-bottom: 8px;
	font-size: 13px;
	font-weight: 700;
}

.input-wrap {
	position: relative;
}

.input-icon {
	position: absolute;
	left: 14px;
	top: 50%;
	transform: translateY(-50%);
	color: #9ca3af;
	font-size: 16px;
}

.form-control {
	display: block;
	width: 100%;
	height: 49px;
	padding: 0 42px;
	border: 1px solid var(--border);
	border-radius: 9px;
	outline: none;
	background: white;
	color: var(--dark);
	font-family: inherit;
	font-size: 13px;
	transition: .2s;
}

.form-control::placeholder {
	color: #9ca3af;
}

.form-control:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(79, 70, 229, .1);
}

textarea.form-control {
	height: 100px;
	padding: 13px 14px;
	resize: vertical;
	line-height: 1.6;
}

.password-toggle {
	position: absolute;
	right: 13px;
	top: 50%;
	transform: translateY(-50%);
	border: none;
	background: transparent;
	cursor: pointer;
	font-size: 12px;
	font-weight: 700;
	color: var(--primary);
}

.help-text {
	margin-top: 6px;
	color: var(--muted);
	font-size: 11px;
} /* SUBMIT BUTTON */
.submit-button {
	width: 100%;
	height: 51px;
	margin-top: 9px;
	border: none;
	border-radius: 9px;
	background: var(--primary);
	color: white;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: .2s;
}

.submit-button:hover {
	background: var(--primary-dark);
	box-shadow: 0 6px 16px rgba(79, 70, 229, .2);
} /* FOOTER */
.login-link {
	margin-top: 23px;
	text-align: center;
	color: var(--muted);
	font-size: 13px;
}

.login-link a {
	color: var(--primary);
	font-weight: 700;
	text-decoration: none;
}

.login-link a:hover {
	text-decoration: underline;
}

.security-note {
	margin-top: 20px;
	text-align: center;
	color: #9ca3af;
	font-size: 11px;
} /* RESPONSIVE */
@media ( max-width : 850px) {
	.page-wrapper {
		grid-template-columns: .8fr 1.2fr;
	}
	.brand-panel {
		padding: 35px 28px;
	}
	.brand-content h1 {
		font-size: 34px;
	}
}

@media ( max-width : 700px) {
	.page-wrapper {
		grid-template-columns: 1fr;
	}
	.brand-panel {
		min-height: 210px;
		padding: 25px;
	}
	.brand-content {
		margin-top: 35px;
	}
	.brand-content h1 {
		font-size: 30px;
	}
	.brand-content p, .benefits, .brand-footer, .brand-panel::before,
		.brand-panel::after {
		display: none;
	}
	.form-panel {
		padding: 30px 22px;
	}
	.heading h2 {
		font-size: 25px;
	}
}
</style>

</head>

<body>

	<div class="page-wrapper">

		<!-- BRAND PANEL -->

		<section class="brand-panel">

			<a href="${pageContext.request.contextPath}/index.jsp" class="logo">

				<span class="logo-box">&#9733;</span>FixNear

			</a>

			<div class="brand-content">

				<div class="badge">SERVICE PROVIDER REGISTRATION</div>

				<h1>
					Grow your business <span>with FixNear.</span>
				</h1>

				<p>Join our network of local professionals and connect with
					customers looking for reliable home services.</p>

				<div class="benefits">

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Connect with local
						customers
					</div>

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Manage your service
						bookings
					</div>

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Grow your service
						business
					</div>

					<div class="benefit">
						<span class="benefit-icon">&#10003;</span> Get verified on FixNear
					</div>

				</div>

			</div>

			<div class="brand-footer">&copy; 2026 FixNear. All rights
				reserved.</div>

		</section>

		<!-- REGISTRATION FORM -->

		<section class="form-panel">

			<div class="form-container">

				<div class="heading">
					<h2>Become a service provider</h2>
					<p>Complete your personal and business details to get started.
					</p>
				</div>

				<c:if test="${not empty requestScope.errorMessage}">
					<div class="error-message" role="alert">
						<c:out value="${requestScope.errorMessage}" />
					</div>
				</c:if>

				<form action="${pageContext.request.contextPath}/provider-register"
					method="post">

					<!-- PERSONAL INFORMATION -->

					<div class="section-title">
						<span class="section-number">01</span> Personal Information
					</div>

					<div class="form-group">
						<label for="fullName">Full Name</label>

						<div class="input-wrap">
							<span class="input-icon">&#9786;</span> <input type="text"
								id="fullName" name="fullName" class="form-control"
								maxlength="100" placeholder="Enter your full name"
								autocomplete="name" required>
						</div>
					</div>

					<div class="form-group">
						<label for="email">Email Address</label>

						<div class="input-wrap">
							<span class="input-icon">&#9993;</span> <input type="email"
								id="email" name="email" class="form-control" maxlength="150"
								placeholder="you@example.com" autocomplete="email" required>
						</div>
					</div>

					<div class="form-group">
						<label for="mobile">Mobile Number</label>

						<div class="input-wrap">
							<span class="input-icon">&#9742;</span> <input type="tel"
								id="mobile" name="mobile" class="form-control"
								pattern="[6-9][0-9]{9}" maxlength="10" inputmode="numeric"
								placeholder="10-digit mobile number"
								title="Enter a valid 10-digit mobile number"
								autocomplete="tel-national" required>
						</div>
					</div>

					<div class="form-group">
						<label for="password">Password</label>

						<div class="input-wrap">
							<span class="input-icon">&#128274;</span> <input type="password"
								id="password" name="password" class="form-control" minlength="8"
								placeholder="Create a password" autocomplete="new-password"
								required>

							<button type="button" class="password-toggle" id="togglePassword"
								aria-label="Show password">Show</button>
						</div>

						<p class="help-text">Use at least 8 characters.</p>
					</div>

					<hr class="divider">

					<!-- BUSINESS INFORMATION -->

					<div class="section-title">
						<span class="section-number">02</span> Business Information
					</div>

					<div class="form-group">
						<label for="businessName">Business Name</label>

						<div class="input-wrap">
							<span class="input-icon">&#8962;</span> <input type="text"
								id="businessName" name="businessName" class="form-control"
								maxlength="150" placeholder="Example: Raj Electrical Services"
								required>
						</div>
					</div>

					<div class="form-group">
						<label for="description">Business Description</label>

						<textarea id="description" name="description" class="form-control"
							rows="3" maxlength="2000"
							placeholder="Describe your services and expertise..."></textarea>
					</div>

					<div class="form-group">
						<label for="experienceYears">Years of Experience</label>

						<div class="input-wrap">
							<span class="input-icon">&#9733;</span> <input type="number"
								id="experienceYears" name="experienceYears" class="form-control"
								min="0" max="60" placeholder="Example: 5" required>
						</div>
					</div>

					<button type="submit" class="submit-button">Register as
						Provider &nbsp; &#8594;</button>

				</form>

				<div class="login-link">
					Already registered? <a
						href="${pageContext.request.contextPath}/login.jsp"> Sign in </a>
				</div>

				<div class="security-note">&#128274; Your account information
					is protected.</div>

			</div>

		</section>

	</div>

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