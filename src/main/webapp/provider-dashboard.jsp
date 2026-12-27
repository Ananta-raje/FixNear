<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<%
if (session.getAttribute("userId") == null || !"PROVIDER".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Provider Dashboard | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-primary">
		<div class="container">

			<a class="navbar-brand fw-bold" href="#"> FixNear Provider </a>

			<div class="text-white">
				Welcome,
				<c:out value="${sessionScope.fullName}" />

				<a href="${pageContext.request.contextPath}/logout"
					class="btn btn-light btn-sm ms-3"> Logout </a>
			</div>

		</div>
	</nav>

	<div class="container mt-5">

		<h2 class="mb-2">Provider Dashboard</h2>

		<p class="text-muted">Manage your business and service activities.
		</p>

		<div class="row g-4 mt-3">

			<!-- Business Profile -->
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<i class="bi bi-person-badge fs-1 text-primary"></i>
						<h5 class="mt-3">My Business Profile</h5>
						<p class="text-muted">View and update your business
							information.</p>
						<button class="btn btn-primary" disabled>Manage Profile</button>
					</div>
				</div>
			</div>

			<!-- Manage Services -->
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<i class="bi bi-tools fs-1 text-success"></i>
						<h5 class="mt-3">My Services</h5>
						<p class="text-muted">Add service categories and manage
							charges.</p>
						<a href="${pageContext.request.contextPath}/provider/services"
							class="btn btn-primary"> Manage Services </a>
					</div>
				</div>
			</div>

			<!-- Bookings -->
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<i class="bi bi-calendar-check fs-1 text-warning"></i>
						<h5 class="mt-3">My Bookings</h5>
						<p class="text-muted">View and manage customer bookings.</p>
						<a href="${pageContext.request.contextPath}/provider/bookings"
							class="btn btn-primary"> View Bookings </a>
					</div>
				</div>
			</div>

			<!-- Availability -->
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<i class="bi bi-clock fs-1 text-info"></i>
						<h5 class="mt-3">Availability</h5>
						<p class="text-muted">Manage your working days and timings.</p>
						<a href="${pageContext.request.contextPath}/provider/availability"
							class="btn btn-primary"> Manage Availability </a>
					</div>
				</div>
			</div>

			<!-- Reviews -->
			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body">
						<i class="bi bi-star fs-1 text-danger"></i>
						<h5 class="mt-3">Ratings & Reviews</h5>
						<p class="text-muted">Check customer feedback and ratings.</p>
						<button class="btn btn-danger" disabled>View Reviews</button>
					</div>
				</div>
			</div>

		</div>

	</div>

</body>
</html>