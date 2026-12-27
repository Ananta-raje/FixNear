<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Book Service | FixNear</title>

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
}

/* NAVBAR */
.navbar {
	background: var(--white);
	border-bottom: 1px solid var(--border);
	padding: 15px 0;
}

.nav-container {
	width: min(1160px, 92%);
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

.nav-link {
	padding: 10px 16px;
	border: 1px solid var(--border);
	border-radius: 9px;
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	transition: 0.2s;
}

.nav-link:hover {
	color: var(--primary);
	border-color: var(--primary);
	background: #eef2ff;
}

/* MAIN */
.container {
	width: min(850px, 92%);
	margin: 40px auto 55px;
}

/* PAGE HEADER */
.page-header {
	margin-bottom: 25px;
}

.eyebrow {
	color: var(--primary);
	font-size: 11px;
	font-weight: 800;
	letter-spacing: 1.2px;
	margin-bottom: 10px;
}

.page-header h1 {
	color: var(--dark);
	font-size: 29px;
	margin-bottom: 9px;
}

.page-header p {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.7;
}

/* BOOKING CARD */
.booking-card {
	background: var(--white);
	border: 1px solid var(--border);
	border-radius: 17px;
	padding: 30px;
	box-shadow: var(--shadow);
}

.card-heading {
	color: var(--dark);
	font-size: 19px;
	margin-bottom: 20px;
}

/* SERVICE DETAILS */
.service-details {
	padding: 23px;
	margin-bottom: 28px;
	background: #eef2ff;
	border: 1px solid #e0e7ff;
	border-radius: 13px;
}

.service-top {
	display: flex;
	align-items: flex-start;
	gap: 15px;
	margin-bottom: 20px;
}

.service-icon {
	flex-shrink: 0;
	width: 48px;
	height: 48px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	background: white;
	color: var(--primary);
	font-size: 23px;
}

.service-heading {
	min-width: 0;
}

.service-heading h3 {
	color: var(--navy);
	font-size: 18px;
	margin-bottom: 5px;
	overflow-wrap: anywhere;
}

.service-heading p {
	color: var(--muted);
	font-size: 12px;
}

.service-info {
	padding-top: 17px;
	border-top: 1px solid #dbe3f5;
}

.info-item {
	margin-bottom: 13px;
}

.info-item:last-child {
	margin-bottom: 0;
}

.info-label {
	display: block;
	color: var(--muted);
	font-size: 11px;
	font-weight: 700;
	margin-bottom: 5px;
}

.info-value {
	color: var(--text);
	font-size: 13px;
	line-height: 1.6;
}

.price-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 10px;
	margin-top: 15px;
	padding-top: 15px;
	border-top: 1px solid #dbe3f5;
}

.price-label {
	color: var(--muted);
	font-size: 12px;
	font-weight: 700;
}

.price-value {
	color: var(--green);
	font-size: 21px;
	font-weight: 800;
}

/* FORM */
.form-section-title {
	color: var(--dark);
	font-size: 17px;
	margin-bottom: 7px;
}

.form-description {
	color: var(--muted);
	font-size: 12px;
	margin-bottom: 22px;
}

.form-group {
	margin-bottom: 20px;
}

.form-label {
	display: block;
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	margin-bottom: 8px;
}

.required {
	color: #dc2626;
}

.form-control {
	width: 100%;
	min-height: 45px;
	padding: 11px 13px;
	border: 1px solid var(--border);
	border-radius: 9px;
	background: white;
	color: var(--dark);
	font-family: inherit;
	font-size: 13px;
	outline: none;
	transition: 0.2s;
}

textarea.form-control {
	min-height: 100px;
	resize: vertical;
	line-height: 1.6;
}

.form-control:focus {
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.10);
}

.form-control::placeholder {
	color: #9ca3af;
}

.form-hint {
	display: block;
	color: var(--muted);
	font-size: 11px;
	margin-top: 7px;
}

/* BUTTONS */
.button-group {
	display: flex;
	gap: 12px;
	margin-top: 28px;
}

.btn {
	min-height: 46px;
	display: inline-flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	padding: 12px 18px;
	border-radius: 9px;
	font-family: inherit;
	font-size: 13px;
	font-weight: 800;
	cursor: pointer;
	transition: 0.2s;
}

.btn-primary {
	flex: 1;
	border: 1px solid var(--primary);
	background: var(--primary);
	color: white;
}

.btn-primary:hover {
	background: var(--primary-dark);
	border-color: var(--primary-dark);
}

.btn-secondary {
	border: 1px solid var(--border);
	background: white;
	color: var(--text);
}

.btn-secondary:hover {
	border-color: var(--primary);
	color: var(--primary);
	background: #eef2ff;
}

/* FOOTER */
.footer {
	background: white;
	border-top: 1px solid var(--border);
	padding: 22px 0;
}

.footer-content {
	width: min(1160px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	gap: 12px;
	color: var(--muted);
	font-size: 12px;
}

/* RESPONSIVE */
@media ( max-width : 600px) {
	.navbar {
		padding: 12px 0;
	}
	.brand {
		font-size: 21px;
	}
	.brand-icon {
		width: 36px;
		height: 36px;
	}
	.nav-link {
		padding: 9px 11px;
		font-size: 11px;
	}
	.container {
		margin-top: 27px;
	}
	.page-header h1 {
		font-size: 25px;
	}
	.booking-card {
		padding: 20px;
	}
	.service-details {
		padding: 18px;
	}
	.button-group {
		flex-direction: column;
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

			<a href="${pageContext.request.contextPath}/index.jsp" class="brand">

				<span class="brand-icon">&#9733;</span> FixNear

			</a> <a href="${pageContext.request.contextPath}/services"
				class="nav-link"> &#8592; All Services </a>

		</div>

	</header>

	<!-- MAIN CONTENT -->

	<main class="container">

		<section class="page-header">

			<div class="eyebrow">FIXNEAR BOOKING</div>

			<h1>Book Your Service</h1>

			<p>Provide your preferred date, time and address to confirm your
				service booking.</p>

		</section>

		<section class="booking-card">

			<h2 class="card-heading">Selected Service</h2>

			<!-- SERVICE DETAILS -->

			<div class="service-details">

				<div class="service-top">

					<div class="service-icon">&#128736;</div>

					<div class="service-heading">

						<h3>
							<c:out value="${service.businessName}" />
						</h3>

						<p>
							<strong>Provider:</strong>
							<c:out value="${service.fullName}" />
						</p>

					</div>

				</div>

				<div class="service-info">

					<div class="info-item">

						<span class="info-label">SERVICE DESCRIPTION</span>

						<p class="info-value">
							<c:out value="${service.serviceDescription}" />
						</p>

					</div>

				</div>

				<div class="price-row">

					<span class="price-label">Service Charge</span> <span
						class="price-value"> &#8377;<c:out
							value="${service.serviceCharge}" />
					</span>

				</div>

				<div class="info-item" style="margin-top: 10px;">

					<span class="info-label">CHARGE TYPE</span>

					<p class="info-value">
						<c:out value="${service.chargeType}" />
					</p>

				</div>

			</div>

			<!-- BOOKING FORM -->

			<h2 class="form-section-title">Booking Information</h2>

			<p class="form-description">Enter the details below to request
				this service.</p>

			<form
				action="${pageContext.request.contextPath}/customer/book-service/submit"
				method="post">

				<input type="hidden" name="serviceId"
					value="<c:out value='${service.serviceId}' />">

				<div class="form-group">

					<label for="bookingDate" class="form-label"> Booking Date <span
						class="required">*</span>
					</label> <input type="date" name="bookingDate" id="bookingDate"
						class="form-control" required> <small class="form-hint">
						Select today or a future date. </small>

				</div>

				<div class="form-group">

					<label for="bookingTime" class="form-label"> Booking Time <span
						class="required">*</span>
					</label> <input type="time" name="bookingTime" id="bookingTime"
						class="form-control" required>

				</div>

				<div class="form-group">

					<label for="serviceAddress" class="form-label"> Service
						Address <span class="required">*</span>
					</label>

					<textarea name="serviceAddress" id="serviceAddress"
						class="form-control" rows="3"
						placeholder="Enter your complete service address" required></textarea>

				</div>

				<div class="form-group">

					<label for="customerNotes" class="form-label"> Additional
						Notes </label>

					<textarea name="customerNotes" id="customerNotes"
						class="form-control" rows="3"
						placeholder="Describe your problem or any special requirements"></textarea>

					<small class="form-hint"> Optional: Share any additional
						information with the provider. </small>

				</div>

				<div class="button-group">

					<button type="submit" class="btn btn-primary">&#10003;
						Confirm Booking</button>

					<a href="${pageContext.request.contextPath}/services"
						class="btn btn-secondary"> Cancel </a>

				</div>

			</form>

		</section>

	</main>

	<!-- FOOTER -->

	<footer class="footer">

		<div class="footer-content">

			<span>&copy; 2026 FixNear. All rights reserved.</span> <span>Connecting
				you with trusted local professionals.</span>

		</div>

	</footer>

	<!-- MINIMUM BOOKING DATE -->

	<script>
		const dateInput = document.getElementById("bookingDate");

		const today = new Date();

		const localDate = new Date(today.getTime() - today.getTimezoneOffset()
				* 60000).toISOString().split("T")[0];

		dateInput.min = localDate;
	</script>

</body>
</html>