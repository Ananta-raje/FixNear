<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Bookings | FixNear</title>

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
	background: white;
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

.nav-actions {
	display: flex;
	align-items: center;
	gap: 10px;
}

.nav-link {
	padding: 10px 15px;
	border: 1px solid var(--border);
	border-radius: 9px;
	color: var(--text);
	font-size: 12px;
	font-weight: 700;
	transition: 0.2s;
}

.nav-link:hover {
	color: var(--primary);
	border-color: var(--primary);
	background: #eef2ff;
}

.logout-link {
	color: #dc2626;
	border-color: #fecaca;
}

.logout-link:hover {
	color: #b91c1c;
	border-color: #dc2626;
	background: #fef2f2;
}

/* MAIN */
.container {
	width: min(1160px, 92%);
	margin: 40px auto 60px;
}

/* PAGE HEADER */
.page-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	margin-bottom: 28px;
}

.eyebrow {
	color: var(--primary);
	font-size: 11px;
	font-weight: 800;
	letter-spacing: 1.2px;
	margin-bottom: 9px;
}

.page-header h1 {
	color: var(--dark);
	font-size: 29px;
	margin-bottom: 9px;
}

.page-header p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
}

.dashboard-btn {
	display: inline-flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	padding: 12px 16px;
	border: 1px solid var(--border);
	border-radius: 9px;
	background: white;
	color: var(--text);
	font-size: 12px;
	font-weight: 800;
	white-space: nowrap;
	transition: 0.2s;
}

.dashboard-btn:hover {
	color: var(--primary);
	border-color: var(--primary);
	background: #eef2ff;
}

/* ALERTS */
.alert {
	padding: 15px 18px;
	margin-bottom: 20px;
	border-radius: 10px;
	font-size: 13px;
	font-weight: 600;
}

.alert-success {
	color: #166534;
	background: #f0fdf4;
	border: 1px solid #bbf7d0;
}

.alert-danger {
	color: #991b1b;
	background: #fef2f2;
	border: 1px solid #fecaca;
}

/* BOOKING CARD */
.booking-card {
	margin-bottom: 22px;
	background: white;
	border: 1px solid var(--border);
	border-radius: 15px;
	box-shadow: var(--shadow);
	overflow: hidden;
	transition: 0.2s;
}

.booking-card:hover {
	border-color: #c7d2fe;
	box-shadow: 0 12px 28px rgba(15, 23, 42, 0.07);
}

.booking-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 12px;
	padding: 21px 24px;
	border-bottom: 1px solid var(--border);
}

.booking-id {
	color: var(--dark);
	font-size: 16px;
	font-weight: 800;
}

.booking-id span {
	color: var(--muted);
	font-size: 12px;
	font-weight: 500;
}

/* STATUS BADGES */
.status {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	padding: 7px 13px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 800;
}

.status-pending {
	background: #fef3c7;
	color: #92400e;
}

.status-accepted {
	background: #dbeafe;
	color: #1d4ed8;
}

.status-progress {
	background: #cffafe;
	color: #0e7490;
}

.status-completed {
	background: #dcfce7;
	color: #15803d;
}

.status-rejected {
	background: #fee2e2;
	color: #b91c1c;
}

.status-default {
	background: #f1f5f9;
	color: #475569;
}

/* CARD BODY */
.card-body {
	padding: 24px;
}

/* CUSTOMER */
.customer-section {
	display: flex;
	align-items: center;
	gap: 14px;
	margin-bottom: 23px;
}

.customer-avatar {
	flex-shrink: 0;
	width: 47px;
	height: 47px;
	display: grid;
	place-items: center;
	border-radius: 13px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 21px;
	font-weight: 800;
}

.customer-info {
	min-width: 0;
}

.customer-info h3 {
	color: var(--dark);
	font-size: 16px;
	margin-bottom: 5px;
	overflow-wrap: anywhere;
}

.customer-info p {
	color: var(--muted);
	font-size: 12px;
}

/* DETAILS */
.section-label {
	color: var(--muted);
	font-size: 10px;
	font-weight: 800;
	letter-spacing: 0.8px;
	margin-bottom: 7px;
}

.service-name {
	color: var(--navy);
	font-size: 16px;
	font-weight: 800;
	line-height: 1.6;
	margin-bottom: 20px;
	overflow-wrap: anywhere;
}

.details-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 19px;
	padding: 20px 0;
	border-top: 1px solid var(--border);
	border-bottom: 1px solid var(--border);
}

.detail-item {
	min-width: 0;
}

.detail-value {
	color: var(--text);
	font-size: 13px;
	line-height: 1.7;
	overflow-wrap: anywhere;
}

.detail-icon {
	margin-right: 6px;
	color: var(--primary);
}

/* AMOUNT */
.booking-footer {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 18px;
	padding-top: 20px;
}

.amount-label {
	color: var(--muted);
	font-size: 11px;
	font-weight: 700;
	margin-bottom: 6px;
}

.amount-value {
	color: var(--green);
	font-size: 22px;
	font-weight: 800;
}

/* ACTION BUTTONS */
.action-group {
	display: flex;
	flex-wrap: wrap;
	gap: 9px;
}

.action-form {
	display: inline-flex;
}

.action-btn {
	min-height: 39px;
	display: inline-flex;
	justify-content: center;
	align-items: center;
	gap: 6px;
	padding: 10px 14px;
	border: 1px solid transparent;
	border-radius: 8px;
	color: white;
	font-family: inherit;
	font-size: 11px;
	font-weight: 800;
	cursor: pointer;
	transition: 0.2s;
}

.accept-btn {
	background: #16a34a;
	border-color: #16a34a;
}

.accept-btn:hover {
	background: #15803d;
}

.reject-btn {
	background: #dc2626;
	border-color: #dc2626;
}

.reject-btn:hover {
	background: #b91c1c;
}

.start-btn {
	background: var(--primary);
	border-color: var(--primary);
}

.start-btn:hover {
	background: var(--primary-dark);
}

.complete-btn {
	background: #16a34a;
	border-color: #16a34a;
}

.complete-btn:hover {
	background: #15803d;
}

.no-action {
	color: var(--muted);
	font-size: 12px;
	font-weight: 600;
}

/* EMPTY STATE */
.empty-state {
	padding: 65px 20px;
	text-align: center;
	background: white;
	border: 1px dashed #cbd5e1;
	border-radius: 16px;
}

.empty-icon {
	font-size: 43px;
	margin-bottom: 17px;
}

.empty-state h2 {
	color: var(--dark);
	font-size: 20px;
	margin-bottom: 10px;
}

.empty-state p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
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
@media ( max-width : 750px) {
	.page-header {
		align-items: flex-start;
		flex-direction: column;
	}
	.details-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
	.booking-footer {
		align-items: flex-start;
		flex-direction: column;
	}
}

@media ( max-width : 550px) {
	.nav-container {
		flex-wrap: wrap;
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
	.card-body {
		padding: 18px;
	}
	.booking-header {
		padding: 18px;
	}
	.details-grid {
		grid-template-columns: 1fr;
		gap: 15px;
	}
	.action-group {
		width: 100%;
		flex-direction: column;
	}
	.action-form {
		width: 100%;
	}
	.action-btn {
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

			<a href="${pageContext.request.contextPath}/provider-dashboard.jsp"
				class="brand"> <span class="brand-icon">&#9733;</span> FixNear

			</a>

			<div class="nav-actions">

				<a href="${pageContext.request.contextPath}/provider-dashboard.jsp"
					class="nav-link"> Dashboard </a> <a
					href="${pageContext.request.contextPath}/logout"
					class="nav-link logout-link"> Logout </a>

			</div>

		</div>

	</header>

	<!-- MAIN CONTENT -->

	<main class="container">

		<!-- PAGE HEADER -->

		<section class="page-header">

			<div>

				<div class="eyebrow">SERVICE PROVIDER PORTAL</div>

				<h1>Manage Bookings</h1>

				<p>Review customer requests and manage your service bookings.</p>

			</div>

			<a href="${pageContext.request.contextPath}/provider-dashboard.jsp"
				class="dashboard-btn"> &#8592; Back to Dashboard </a>

		</section>

		<!-- SUCCESS MESSAGE -->

		<c:if test="${param.success == 'updated'}">

			<div class="alert alert-success">&#10003; Booking status
				updated successfully!</div>

		</c:if>

		<!-- ERROR MESSAGE -->

		<c:if test="${param.error == 'invalid'}">

			<div class="alert alert-danger">&#9888; Invalid booking or
				status transition. Please try again.</div>

		</c:if>

		<!-- BOOKINGS -->

		<c:choose>

			<c:when test="${empty bookings}">

				<div class="empty-state">

					<div class="empty-icon">&#128197;</div>

					<h2>No Bookings Yet</h2>

					<p>Customer booking requests will appear here when someone
						books one of your services.</p>

				</div>

			</c:when>

			<c:otherwise>

				<c:forEach var="booking" items="${bookings}">

					<article class="booking-card">

						<!-- BOOKING HEADER -->

						<div class="booking-header">

							<div class="booking-id">

								Booking #
								<c:out value="${booking.bookingId}" />

							</div>

							<!-- STATUS -->

							<c:choose>

								<c:when test="${booking.bookingStatus == 'PENDING'}">

									<span class="status status-pending"> &#9679; PENDING </span>

								</c:when>

								<c:when test="${booking.bookingStatus == 'ACCEPTED'}">

									<span class="status status-accepted"> &#9679; ACCEPTED </span>

								</c:when>

								<c:when test="${booking.bookingStatus == 'IN_PROGRESS'}">

									<span class="status status-progress"> &#9679; IN
										PROGRESS </span>

								</c:when>

								<c:when test="${booking.bookingStatus == 'COMPLETED'}">

									<span class="status status-completed"> &#9679; COMPLETED
									</span>

								</c:when>

								<c:when test="${booking.bookingStatus == 'REJECTED'}">

									<span class="status status-rejected"> &#9679; REJECTED </span>

								</c:when>

								<c:otherwise>

									<span class="status status-default"> <c:out
											value="${booking.bookingStatus}" />
									</span>

								</c:otherwise>

							</c:choose>

						</div>

						<!-- BOOKING BODY -->

						<div class="card-body">

							<!-- CUSTOMER DETAILS -->

							<div class="customer-section">

								<div class="customer-avatar">&#128100;</div>

								<div class="customer-info">

									<h3>
										<c:out value="${booking.customerName}" />
									</h3>

									<p>
										<c:out value="${booking.customerMobile}" />
									</p>

								</div>

							</div>

							<!-- SERVICE -->

							<div class="section-label">SERVICE REQUESTED</div>

							<h2 class="service-name">

								<c:out value="${booking.serviceDescription}" />

							</h2>

							<!-- BOOKING DETAILS -->

							<div class="details-grid">

								<div class="detail-item">

									<div class="section-label">BOOKING DATE</div>

									<p class="detail-value">

										<span class="detail-icon">&#128197;</span>

										<c:out value="${booking.bookingDate}" />

									</p>

								</div>

								<div class="detail-item">

									<div class="section-label">BOOKING TIME</div>

									<p class="detail-value">

										<span class="detail-icon">&#128336;</span>

										<c:out value="${booking.bookingTime}" />

									</p>

								</div>

								<div class="detail-item">

									<div class="section-label">SERVICE ADDRESS</div>

									<p class="detail-value">

										<span class="detail-icon">&#128205;</span>

										<c:out value="${booking.serviceAddress}" />

									</p>

								</div>

							</div>

							<!-- AMOUNT AND ACTIONS -->

							<div class="booking-footer">

								<div>

									<div class="amount-label">BOOKING AMOUNT</div>

									<div class="amount-value">

										&#8377;
										<c:out value="${booking.totalAmount}" />

									</div>

								</div>

								<div class="action-group">

									<c:choose>

										<!-- PENDING: ACCEPT OR REJECT -->

										<c:when test="${booking.bookingStatus == 'PENDING'}">

											<form
												action="${pageContext.request.contextPath}/provider/bookings/status"
												method="post" class="action-form">

												<input type="hidden" name="bookingId"
													value="${booking.bookingId}"> <input type="hidden"
													name="status" value="ACCEPTED">

												<button type="submit" class="action-btn accept-btn">

													&#10003; Accept</button>

											</form>

											<form
												action="${pageContext.request.contextPath}/provider/bookings/status"
												method="post" class="action-form">

												<input type="hidden" name="bookingId"
													value="${booking.bookingId}"> <input type="hidden"
													name="status" value="REJECTED">

												<button type="submit" class="action-btn reject-btn">

													&#10005; Reject</button>

											</form>

										</c:when>

										<!-- ACCEPTED: START SERVICE -->

										<c:when test="${booking.bookingStatus == 'ACCEPTED'}">

											<form
												action="${pageContext.request.contextPath}/provider/bookings/status"
												method="post" class="action-form">

												<input type="hidden" name="bookingId"
													value="${booking.bookingId}"> <input type="hidden"
													name="status" value="IN_PROGRESS">

												<button type="submit" class="action-btn start-btn">

													&#9654; Start Service</button>

											</form>

										</c:when>

										<!-- IN PROGRESS: COMPLETE -->

										<c:when test="${booking.bookingStatus == 'IN_PROGRESS'}">

											<form
												action="${pageContext.request.contextPath}/provider/bookings/status"
												method="post" class="action-form">

												<input type="hidden" name="bookingId"
													value="${booking.bookingId}"> <input type="hidden"
													name="status" value="COMPLETED">

												<button type="submit" class="action-btn complete-btn">

													&#10003; Complete Service</button>

											</form>

										</c:when>

										<!-- NO ACTION -->

										<c:otherwise>

											<span class="no-action"> No actions available </span>

										</c:otherwise>

									</c:choose>

								</div>

							</div>

						</div>

					</article>

				</c:forEach>

			</c:otherwise>

		</c:choose>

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