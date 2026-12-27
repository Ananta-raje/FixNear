<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-dark">
		<div class="container">
			<a class="navbar-brand fw-bold" href="#">FixNear Admin</a>

			<div class="text-white">
				Welcome,
				<c:out value="${sessionScope.fullName}" />

				<a href="${pageContext.request.contextPath}/logout"
					class="btn btn-outline-light btn-sm ms-3"> Logout </a>
			</div>
		</div>
	</nav>

	<div class="container mt-5">

		<h2 class="mb-2">Admin Dashboard</h2>

		<p class="text-muted">Manage FixNear platform activities.</p>

		<div class="row g-4 mt-3">

			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body text-center">

						<i class="bi bi-person-check fs-1 text-primary"></i>

						<h5 class="mt-3">Provider Verification</h5>

						<p class="text-muted">Review and verify registered service
							providers.</p>

						<a
							href="${pageContext.request.contextPath}/admin/providers/pending"
							class="btn btn-primary"> Manage Providers </a>

					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body text-center">

						<i class="bi bi-people fs-1 text-success"></i>

						<h5 class="mt-3">Customer Management</h5>

						<p class="text-muted">Manage registered customers.</p>

						<button class="btn btn-secondary" disabled>Coming Soon</button>

					</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card shadow-sm h-100">
					<div class="card-body text-center">

						<i class="bi bi-calendar-check fs-1 text-warning"></i>

						<h5 class="mt-3">Booking Management</h5>

						<p class="text-muted">Monitor customer service bookings.</p>

						<button class="btn btn-secondary" disabled>Coming Soon</button>

					</div>
				</div>
			</div>

		</div>
	</div>

</body>
</html>