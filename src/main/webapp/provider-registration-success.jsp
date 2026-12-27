<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registration Successful | FixNear</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 25px;
	font-family: Arial, Helvetica, sans-serif;
	background: #f4f6fc;
	color: #111827;
}

.success-card {
	width: 100%;
	max-width: 540px;
	padding: 48px 42px;
	background: #ffffff;
	border: 1px solid #e5e7eb;
	border-radius: 18px;
	text-align: center;
	box-shadow: 0 15px 45px rgba(15, 23, 42, 0.07);
}

.brand {
	margin-bottom: 35px;
	color: #4f46e5;
	font-size: 25px;
	font-weight: 800;
	text-decoration: none;
}

.brand-icon {
	display: inline-grid;
	width: 38px;
	height: 38px;
	margin-right: 7px;
	place-items: center;
	border-radius: 10px;
	background: #4f46e5;
	color: white;
}

.success-icon {
	display: grid;
	width: 82px;
	height: 82px;
	margin: 0 auto 25px;
	place-items: center;
	border-radius: 50%;
	background: #dcfce7;
	color: #15803d;
	font-size: 42px;
	font-weight: bold;
}

h1 {
	margin-bottom: 13px;
	color: #111827;
	font-size: 28px;
}

.description {
	margin-bottom: 25px;
	color: #6b7280;
	font-size: 14px;
	line-height: 1.7;
}

.user-id-box {
	margin: 25px 0;
	padding: 16px;
	border: 1px solid #e0e7ff;
	border-radius: 10px;
	background: #eef2ff;
}

.user-id-label {
	display: block;
	margin-bottom: 7px;
	color: #6b7280;
	font-size: 12px;
	font-weight: 700;
	text-transform: uppercase;
	letter-spacing: 0.6px;
}

.user-id {
	color: #4338ca;
	font-size: 22px;
	font-weight: 800;
}

.verification-box {
	margin: 25px 0;
	padding: 18px;
	border: 1px solid #fde68a;
	border-radius: 10px;
	background: #fffbeb;
	text-align: left;
}

.verification-box h3 {
	margin-bottom: 8px;
	color: #92400e;
	font-size: 14px;
}

.verification-box p {
	color: #78350f;
	font-size: 13px;
	line-height: 1.7;
}

.home-button {
	display: inline-block;
	width: 100%;
	margin-top: 8px;
	padding: 15px 20px;
	border-radius: 9px;
	background: #4f46e5;
	color: white;
	font-size: 14px;
	font-weight: 700;
	text-decoration: none;
	transition: 0.2s;
}

.home-button:hover {
	background: #4338ca;
	box-shadow: 0 6px 16px rgba(79, 70, 229, 0.2);
}

.footer-text {
	margin-top: 25px;
	color: #9ca3af;
	font-size: 11px;
}

@media ( max-width : 500px) {
	.success-card {
		padding: 35px 23px;
	}
	h1 {
		font-size: 24px;
	}
}
</style>

</head>

<body>

	<main class="success-card">

		<a href="${pageContext.request.contextPath}/index.jsp" class="brand">
			<span class="brand-icon">&#9733;</span>FixNear
		</a>

		<div class="success-icon">&#10003;</div>

		<h1>Registration Successful!</h1>

		<p class="description">
			<c:out value="${requestScope.successMessage}" />
			Your provider account has been created successfully.
		</p>

		<div class="user-id-box">
			<span class="user-id-label">Your User ID</span> <span class="user-id">
				<c:out value="${requestScope.userId}" />
			</span>
		</div>

		<div class="verification-box">
			<h3>&#9203; Admin Verification Pending</h3>
			<p>Your account is currently waiting for admin verification. Your
				services will become visible to customers after your account is
				approved.</p>
		</div>

		<a href="${pageContext.request.contextPath}/index.jsp"
			class="home-button"> Back to Home &#8594; </a>

		<p class="footer-text">&copy; 2026 FixNear. All rights reserved.</p>

	</main>

</body>
</html>