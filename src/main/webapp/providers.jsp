<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Providers | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body class="bg-light">

	<div class="container mt-5">

		<h2 class="text-center mb-4">Available Service Providers</h2>

		<div class="row g-4">

			<c:forEach var="provider" items="${providers}">

				<div class="col-md-4">

					<div class="card shadow-sm h-100">

						<div class="card-body">

							<h5 class="card-title">
								<c:out value="${provider.businessName}" />
							</h5>

							<p class="text-muted mb-2">
								<i class="bi bi-person-circle"></i>
								<c:out value="${provider.fullName}" />
							</p>

							<p>
								<c:out value="${provider.description}" />
							</p>

							<p>
								<strong>Experience:</strong>
								<c:out value="${provider.experienceYears}" />
								years
							</p>

							<p>
								<strong>Service:</strong>
								<c:out value="${provider.serviceDescription}" />
							</p>

							<h5 class="text-success">
								₹
								<c:out value="${provider.serviceCharge}" />
								<small class="text-muted"> / <c:out
										value="${provider.chargeType}" />
								</small>
							</h5>

							<p>
								<i class="bi bi-star-fill text-warning"></i>
								<c:out value="${provider.averageRating}" />
								(
								<c:out value="${provider.totalReviews}" />
								reviews)
							</p>

							<a
								href="${pageContext.request.contextPath}/customer/book-service?serviceId=${provider.serviceId}"
								class="btn btn-primary w-100"> <i
								class="bi bi-calendar-check"></i> Book Now
							</a>

						</div>

					</div>

				</div>

			</c:forEach>

			<c:if test="${empty providers}">
				<div class="col-12 text-center">
					<div class="alert alert-info">No verified service providers
						are available for this category yet.</div>
				</div>
			</c:if>

		</div>

		<div class="text-center mt-4">
			<a href="${pageContext.request.contextPath}/services"
				class="btn btn-outline-primary"> <i class="bi bi-arrow-left"></i>
				Back to Services
			</a>
		</div>

	</div>

</body>
</html>