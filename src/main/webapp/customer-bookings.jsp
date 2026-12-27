<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Bookings | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f7fc;
}

.booking-card {
	background: white;
	border-radius: 14px;
	padding: 24px;
	margin-bottom: 20px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.06);
}

.status {
	font-weight: 700;
	padding: 7px 13px;
	border-radius: 20px;
	display: inline-block;
	font-size: 13px;
}

.PENDING {
	background: #fff3cd;
	color: #856404;
}

.ACCEPTED {
	background: #cfe2ff;
	color: #084298;
}

.REJECTED {
	background: #f8d7da;
	color: #842029;
}

.IN_PROGRESS {
	background: #cff4fc;
	color: #055160;
}

.COMPLETED {
	background: #d1e7dd;
	color: #0f5132;
}

.CANCELLED {
	background: #e2e3e5;
	color: #41464b;
}
</style>
</head>

<body>

	<nav class="navbar navbar-dark bg-primary">
		<div class="container">
			<a href="${pageContext.request.contextPath}/customer-dashboard.jsp"
				class="navbar-brand fw-bold">FixNear</a> <a
				href="${pageContext.request.contextPath}/logout"
				class="btn btn-outline-light">Logout</a>
		</div>
	</nav>

	<div class="container py-5">

		<div class="d-flex justify-content-between align-items-center mb-4">
			<h2>My Bookings</h2>

			<a href="${pageContext.request.contextPath}/services"
				class="btn btn-primary">Find Services</a>
		</div>

		<c:if test="${param.success == 'created'}">
			<div class="alert alert-success">
				Booking created successfully! Booking ID: <strong><c:out
						value="${param.bookingId}" /></strong>
			</div>
		</c:if>

		<c:choose>

			<c:when test="${empty bookings}">
				<div class="alert alert-info text-center p-5">
					<h4>No Bookings Yet</h4>
					<p>You haven't booked any services yet.</p>

					<a href="${pageContext.request.contextPath}/services"
						class="btn btn-primary"> Explore Services </a>
				</div>
			</c:when>

			<c:otherwise>

				<c:forEach var="booking" items="${bookings}">

					<div class="booking-card">

						<div class="d-flex justify-content-between flex-wrap gap-2">

							<h5>Booking #${booking.bookingId}</h5>

							<span class="status ${booking.bookingStatus}"> <c:out
									value="${booking.bookingStatus}" />
							</span>

						</div>

						<hr>

						<p>
							<strong>Service:</strong>
							<c:out value="${booking.serviceDescription}" />
						</p>

						<p>
							<strong>Date:</strong>
							<c:out value="${booking.bookingDate}" />
						</p>

						<p>
							<strong>Time:</strong>
							<c:out value="${booking.bookingTime}" />
						</p>

						<p>
							<strong>Address:</strong>
							<c:out value="${booking.serviceAddress}" />
						</p>

						<p>
							<strong>Amount:</strong> ₹
							<c:out value="${booking.totalAmount}" />
						</p>

						<p>
							<strong>Notes:</strong>
							<c:out value="${booking.customerNotes}"
								default="No additional notes" />
						</p>

					</div>

				</c:forEach>

			</c:otherwise>

		</c:choose>

	</div>

</body>
</html>