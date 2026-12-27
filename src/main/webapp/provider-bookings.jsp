<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Bookings - FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<!-- Navbar -->
	<nav class="navbar navbar-dark bg-dark">
		<div class="container">

			<a class="navbar-brand fw-bold"
				href="${pageContext.request.contextPath}/provider-dashboard.jsp">
				FixNear </a> <a href="${pageContext.request.contextPath}/logout"
				class="btn btn-outline-light btn-sm"> Logout </a>

		</div>
	</nav>

	<div class="container py-5">

		<!-- Page Heading -->
		<div class="d-flex justify-content-between align-items-center mb-4">

			<div>
				<h2 class="fw-bold">My Bookings</h2>

				<p class="text-muted mb-0">View and manage your customer
					bookings.</p>
			</div>

			<a href="${pageContext.request.contextPath}/provider-dashboard.jsp"
				class="btn btn-outline-secondary"> <i class="bi bi-arrow-left"></i>
				Dashboard

			</a>

		</div>

		<!-- Success Message -->
		<c:if test="${param.success == 'updated'}">
			<div class="alert alert-success">Booking status updated
				successfully!</div>
		</c:if>

		<!-- Error Message -->
		<c:if test="${param.error == 'invalid'}">
			<div class="alert alert-danger">Invalid booking or status
				transition.</div>
		</c:if>

		<c:choose>

			<c:when test="${empty bookings}">

				<div class="card border-0 shadow-sm text-center p-5">

					<i class="bi bi-calendar-x display-3 text-secondary"></i>

					<h4 class="mt-3">No Bookings Yet</h4>

					<p class="text-muted">Customer bookings will appear here when
						someone books your service.</p>

				</div>

			</c:when>

			
			<c:otherwise>

				<div class="card border-0 shadow-sm">

					<div class="card-body">

						<div class="table-responsive">

							<table class="table table-hover align-middle">

								<thead class="table-dark">

									<tr>
										<th>Booking ID</th>
										<th>Customer</th>
										<th>Mobile</th>
										<th>Service</th>
										<th>Date</th>
										<th>Time</th>
										<th>Amount</th>
										<th>Address</th>
										<th>Status</th>
										<th>Actions</th>
									</tr>

								</thead>

								<tbody>

									<c:forEach var="booking" items="${bookings}">

										<tr>

											<td>#${booking.bookingId}</td>

											<td><c:out value="${booking.customerName}" /></td>

											<td><c:out value="${booking.customerMobile}" /></td>

											<td><c:out value="${booking.serviceDescription}" /></td>

											<td>${booking.bookingDate}</td>

											<td>${booking.bookingTime}</td>

											<td>₹${booking.totalAmount}</td>

											<td><c:out value="${booking.serviceAddress}" /></td>

											<!-- Booking Status -->
											<td><c:choose>

													<c:when test="${booking.bookingStatus == 'PENDING'}">
														<span class="badge bg-warning text-dark"> PENDING </span>
													</c:when>

													<c:when test="${booking.bookingStatus == 'ACCEPTED'}">
														<span class="badge bg-primary"> ACCEPTED </span>
													</c:when>

													<c:when test="${booking.bookingStatus == 'IN_PROGRESS'}">
														<span class="badge bg-info text-dark"> IN PROGRESS
														</span>
													</c:when>

													<c:when test="${booking.bookingStatus == 'COMPLETED'}">
														<span class="badge bg-success"> COMPLETED </span>
													</c:when>

													<c:when test="${booking.bookingStatus == 'REJECTED'}">
														<span class="badge bg-danger"> REJECTED </span>
													</c:when>

													<c:otherwise>
														<span class="badge bg-secondary"> <c:out
																value="${booking.bookingStatus}" />
														</span>
													</c:otherwise>

												</c:choose></td>

											
											<td><c:choose>

													<c:when test="${booking.bookingStatus == 'PENDING'}">

														<form
															action="${pageContext.request.contextPath}/provider/bookings/status"
															method="post" class="d-inline">

															<input type="hidden" name="bookingId"
																value="${booking.bookingId}"> <input
																type="hidden" name="status" value="ACCEPTED">

															<button type="submit" class="btn btn-success btn-sm mb-1">
																Accept</button>

														</form>

														<form
															action="${pageContext.request.contextPath}/provider/bookings/status"
															method="post" class="d-inline">

															<input type="hidden" name="bookingId"
																value="${booking.bookingId}"> <input
																type="hidden" name="status" value="REJECTED">

															<button type="submit" class="btn btn-danger btn-sm mb-1">
																Reject</button>

														</form>

													</c:when>


													<c:when test="${booking.bookingStatus == 'ACCEPTED'}">

														<form
															action="${pageContext.request.contextPath}/provider/bookings/status"
															method="post">

															<input type="hidden" name="bookingId"
																value="${booking.bookingId}"> <input
																type="hidden" name="status" value="IN_PROGRESS">

															<button type="submit" class="btn btn-primary btn-sm">
																Start Service</button>

														</form>

													</c:when>


													<c:when test="${booking.bookingStatus == 'IN_PROGRESS'}">

														<form
															action="${pageContext.request.contextPath}/provider/bookings/status"
															method="post">

															<input type="hidden" name="bookingId"
																value="${booking.bookingId}"> <input
																type="hidden" name="status" value="COMPLETED">

															<button type="submit" class="btn btn-success btn-sm">
																Complete</button>

														</form>

													</c:when>


													<c:otherwise>

														<span class="text-muted"> No actions available </span>

													</c:otherwise>

												</c:choose></td>

										</tr>

									</c:forEach>

								</tbody>

							</table>

						</div>

					</div>

				</div>

			</c:otherwise>

		</c:choose>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>