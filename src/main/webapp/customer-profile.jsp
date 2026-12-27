<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<%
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

<style>
:root {
	--primary: #4f46e5;
	--primary-dark: #4338ca;
	--navy: #172554;
	--background: #f8fafc;
	--white: #ffffff;
	--dark: #111827;
	--text: #374151;
	--muted: #6b7280;
	--border: #e5e7eb;
	--green: #15803d;
	--red: #dc2626;
	--shadow: 0 8px 25px rgba(15, 23, 42, 0.05);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	background: var(--background);
	color: var(--text);
	font-family: Arial, Helvetica, sans-serif;
}

a {
	text-decoration: none;
} /* NAVBAR */
.navbar {
	background: var(--white);
	border-bottom: 1px solid var(--border);
	padding: 16px 0;
}

.nav-container {
	width: min(1100px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
}

.brand {
	display: flex;
	align-items: center;
	gap: 10px;
	color: var(--navy);
	font-size: 24px;
	font-weight: 800;
}

.brand-icon {
	width: 40px;
	height: 40px;
	display: grid;
	place-items: center;
	border-radius: 11px;
	background: var(--primary);
	color: white;
	font-size: 21px;
}

.nav-right {
	display: flex;
	align-items: center;
	gap: 18px;
}

.welcome {
	color: var(--muted);
	font-size: 13px;
}

.welcome strong {
	color: var(--dark);
}

.logout-btn {
	padding: 9px 16px;
	border: 1px solid var(--border);
	border-radius: 9px;
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	transition: 0.2s;
}

.logout-btn:hover {
	color: var(--red);
	border-color: #fecaca;
	background: #fef2f2;
} /* MAIN */
.container {
	width: min(900px, 92%);
	margin: 38px auto 50px;
}

.page-heading {
	margin-bottom: 25px;
}

.eyebrow {
	color: var(--primary);
	font-size: 11px;
	font-weight: 800;
	letter-spacing: 1.2px;
	margin-bottom: 9px;
}

.page-heading h1 {
	color: var(--dark);
	font-size: 29px;
	margin-bottom: 8px;
}

.page-heading p {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.7;
} /* PROFILE CARD */
.profile-card {
	background: var(--white);
	border: 1px solid var(--border);
	border-radius: 17px;
	overflow: hidden;
	box-shadow: var(--shadow);
}

.card-header {
	padding: 23px 30px;
	border-bottom: 1px solid var(--border);
	display: flex;
	align-items: center;
	gap: 14px;
}

.profile-icon {
	width: 45px;
	height: 45px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 22px;
}

.card-header h2 {
	color: var(--dark);
	font-size: 17px;
	margin-bottom: 4px;
}

.card-header p {
	color: var(--muted);
	font-size: 12px;
}

.card-body {
	padding: 30px;
} /* ALERTS */
.alert {
	padding: 13px 16px;
	margin-bottom: 23px;
	border: 1px solid;
	border-radius: 9px;
	font-size: 13px;
	line-height: 1.6;
}

.alert-success {
	color: #166534;
	background: #f0fdf4;
	border-color: #bbf7d0;
}

.alert-error {
	color: #991b1b;
	background: #fef2f2;
	border-color: #fecaca;
} /* FORM */
.form-section-title {
	color: var(--dark);
	font-size: 14px;
	font-weight: 800;
	margin-bottom: 18px;
}

.form-grid {
	display: grid;
	grid-template-columns: repeat(2, minmax(0, 1fr));
	gap: 21px;
}

.form-group {
	min-width: 0;
}

.form-group.full {
	grid-column: 1/-1;
}

label {
	display: block;
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	margin-bottom: 8px;
}

.required {
	color: var(--red);
}

input, textarea {
	width: 100%;
	padding: 12px 14px;
	border: 1px solid var(--border);
	border-radius: 9px;
	background: white;
	color: var(--dark);
	font-family: inherit;
	font-size: 13px;
	transition: 0.2s;
}

input {
	height: 45px;
}

textarea {
	min-height: 95px;
	resize: vertical;
	line-height: 1.6;
}

input:focus, textarea:focus {
	outline: none;
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.10);
}

input[readonly] {
	background: #f3f4f6;
	color: var(--muted);
	cursor: not-allowed;
}

.hint {
	color: var(--muted);
	font-size: 11px;
	margin-top: 7px;
	line-height: 1.5;
} /* FORM ACTIONS */
.form-actions {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 12px;
	flex-wrap: wrap;
	margin-top: 30px;
	padding-top: 23px;
	border-top: 1px solid var(--border);
}

.btn {
	display: inline-flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	min-height: 43px;
	padding: 11px 19px;
	border-radius: 9px;
	font-family: inherit;
	font-size: 13px;
	font-weight: 800;
	cursor: pointer;
	transition: 0.2s;
}

.btn-back {
	color: var(--text);
	background: white;
	border: 1px solid var(--border);
}

.btn-back:hover {
	background: #f9fafb;
	border-color: #9ca3af;
}

.btn-save {
	color: white;
	background: var(--primary);
	border: 1px solid var(--primary);
}

.btn-save:hover {
	background: var(--primary-dark);
	border-color: var(--primary-dark);
	transform: translateY(-1px);
}

a:focus-visible, button:focus-visible {
	outline: 3px solid #fbbf24;
	outline-offset: 3px;
} /* FOOTER */
.footer {
	padding: 21px 0;
	border-top: 1px solid var(--border);
	background: white;
}

.footer-content {
	width: min(1100px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	gap: 12px;
	color: var(--muted);
	font-size: 12px;
} /* RESPONSIVE */
@media ( max-width : 600px) {
	.nav-container {
		align-items: flex-start;
	}
	.brand {
		font-size: 21px;
	}
	.brand-icon {
		width: 35px;
		height: 35px;
	}
	.nav-right {
		gap: 8px;
	}
	.welcome {
		display: none;
	}
	.logout-btn {
		padding: 8px 11px;
	}
	.container {
		margin-top: 27px;
	}
	.page-heading h1 {
		font-size: 25px;
	}
	.card-header {
		padding: 19px;
	}
	.card-body {
		padding: 21px;
	}
	.form-grid {
		grid-template-columns: 1fr;
		gap: 18px;
	}
	.form-group.full {
		grid-column: auto;
	}
	.form-actions {
		flex-direction: column-reverse;
		align-items: stretch;
	}
	.btn {
		width: 100%;
	}
	.footer-content {
		flex-direction: column;
		text-align: center;
	}
}
</style>

</head>

<body>

	<!-- NAVBAR -->

	<header class="navbar">

		<div class="nav-container">

			<a href="${pageContext.request.contextPath}/customer-dashboard.jsp"
				class="brand"> <span class="brand-icon">&#9733;</span> FixNear

			</a>

			<div class="nav-right">

				<span class="welcome"> Welcome, <strong> <c:out
							value="${sessionScope.fullName}" />
				</strong>
				</span> <a href="${pageContext.request.contextPath}/logout"
					class="logout-btn"> Logout &#8594; </a>

			</div>

		</div>

	</header>

	<main class="container">

		<!-- PAGE HEADING -->

		<section class="page-heading">

			<div class="eyebrow">ACCOUNT SETTINGS</div>

			<h1>My Profile</h1>

			<p>Manage your personal information and keep your contact details
				up to date.</p>

		</section>

		<!-- PROFILE FORM CARD -->

		<section class="profile-card">

			<div class="card-header">

				<div class="profile-icon">&#128100;</div>

				<div>
					<h2>Personal Information</h2>
					<p>Update your profile details below.</p>
				</div>

			</div>

			<div class="card-body">

				<!-- SUCCESS MESSAGE -->

				<c:if test="${param.success == 'updated'}">

					<div class="alert alert-success" role="status">Profile
						updated successfully!</div>

				</c:if>

				<!-- ERROR MESSAGE -->

				<c:if test="${not empty requestScope.errorMessage}">

					<div class="alert alert-error" role="alert">
						<c:out value="${requestScope.errorMessage}" />
					</div>

				</c:if>

				<form action="${pageContext.request.contextPath}/profile"
					method="post">

					<div class="form-section-title">Basic Details</div>

					<div class="form-grid">

						<!-- FULL NAME -->

						<div class="form-group">

							<label for="fullName"> Full Name <span class="required">*</span>
							</label> <input type="text" id="fullName" name="fullName"
								value="<c:out value='${profile.fullName}'/>" maxlength="100"
								autocomplete="name" required>

						</div>

						<!-- MOBILE -->

						<div class="form-group">

							<label for="mobile"> Mobile Number <span class="required">*</span>
							</label> <input type="text" id="mobile" name="mobile"
								value="<c:out value='${profile.mobile}'/>" pattern="[0-9]{10}"
								maxlength="10" inputmode="numeric"
								title="Enter exactly 10 digits" autocomplete="tel" required>

						</div>

						<!-- EMAIL -->

						<div class="form-group full">

							<label for="email"> Email Address </label> <input type="email"
								id="email" value="<c:out value='${profile.email}'/>"
								autocomplete="email" readonly>

							<p class="hint">Your registered email address cannot be
								changed from this page.</p>

						</div>

					</div>

					<div class="form-section-title" style="margin-top: 30px;">
						Address Details</div>

					<div class="form-grid">

						<!-- ADDRESS -->

						<div class="form-group full">

							<label for="address"> Address <span class="required">*</span>
							</label>

							<textarea id="address" name="address" maxlength="255"
								autocomplete="street-address" required><c:out
									value="${profile.address}" /></textarea>

						</div>

						<!-- CITY -->

						<div class="form-group">

							<label for="city"> City <span class="required">*</span>
							</label> <input type="text" id="city" name="city"
								value="<c:out value='${profile.city}'/>" maxlength="100"
								autocomplete="address-level2" required>

						</div>

						<!-- STATE -->

						<div class="form-group">

							<label for="state"> State <span class="required">*</span>
							</label> <input type="text" id="state" name="state"
								value="<c:out value='${profile.state}'/>" maxlength="100"
								autocomplete="address-level1" required>

						</div>

						<!-- PINCODE -->

						<div class="form-group">

							<label for="pincode"> Pincode <span class="required">*</span>
							</label> <input type="text" id="pincode" name="pincode"
								value="<c:out value='${profile.pincode}'/>" pattern="[0-9]{6}"
								maxlength="6" inputmode="numeric" title="Enter exactly 6 digits"
								autocomplete="postal-code" required>

						</div>

					</div>

					<!-- ACTION BUTTONS -->

					<div class="form-actions">

						<a
							href="${pageContext.request.contextPath}/customer-dashboard.jsp"
							class="btn btn-back"> &#8592; Back to Dashboard </a>

						<button type="submit" class="btn btn-save">&#10003;
							Update Profile</button>

					</div>

				</form>

			</div>

		</section>

	</main>

	<!-- FOOTER -->

	<footer class="footer">

		<div class="footer-content">

			<span>&copy; 2026 FixNear. All rights reserved.</span> <span>Connecting
				you with trusted local professionals.</span>

		</div>

	</footer>

</body>
</html>