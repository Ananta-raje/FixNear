<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage My Services | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-primary">
		<div class="container">
			<a class="navbar-brand fw-bold"
				href="${pageContext.request.contextPath}/provider-dashboard.jsp">
				FixNear Provider </a> <a
				href="${pageContext.request.contextPath}/logout"
				class="btn btn-outline-light"> Logout </a>
		</div>
	</nav>

	<div class="container py-5">
		<!-- Success Message -->
		<c:if test="${not empty param.success}">
			<div class="alert alert-success alert-dismissible fade show"
				role="alert">

				<c:choose>
					<c:when test="${param.success == 'added'}">
                Service added successfully!
            </c:when>

					<c:when test="${param.success == 'updated'}">
                Service updated successfully!
            </c:when>

					<c:when test="${param.success == 'deactivated'}">
                Service deactivated successfully!
            </c:when>

					<c:when test="${param.success == 'activated'}">
                Service reactivated successfully!
            </c:when>
				</c:choose>

				<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			</div>
		</c:if>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="alert alert-danger alert-dismissible fade show">
				<i class="bi bi-exclamation-circle"></i>
				<c:out value="${errorMessage}" />
				<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			</div>
		</c:if>

		<div class="d-flex justify-content-between align-items-center mb-4">

			<h2>Manage My Services</h2>

			<a href="${pageContext.request.contextPath}/provider-dashboard.jsp"
				class="btn btn-secondary"> <i class="bi bi-arrow-left"></i>
				Dashboard
			</a>

		</div>

		<!-- Add Service Form -->

		<div class="card shadow-sm mb-5">

			<div class="card-header bg-white">
				<h5 class="mb-0">Add New Service</h5>
			</div>

			<div class="card-body">

				<form action="${pageContext.request.contextPath}/provider/services"
					method="post">

					<div class="mb-3">

						<label class="form-label">Service Category</label> <select
							name="categoryId" class="form-select" required>

							<option value="">Select Category</option>

							<c:forEach var="category" items="${categories}">

								<option value="${category.categoryId}">
									<c:out value="${category.categoryName}" />
								</option>

							</c:forEach>

						</select>

					</div>

					<div class="mb-3">

						<label class="form-label">Service Description</label>

						<textarea name="serviceDescription" class="form-control" rows="3"
							minlength="10" maxlength="1000"
							placeholder="Describe the service you provide..." required></textarea>

					</div>

					<div class="mb-3">

						<label class="form-label">Service Charge (₹)</label> <input
							type="number" name="serviceCharge" class="form-control" min="1"
							step="0.01" placeholder="Enter your charge" required>

					</div>

					<div class="mb-3">

						<label class="form-label">Charge Type</label> <select
							name="chargeType" class="form-select" required>

							<option value="">Select Charge Type</option>
							<option value="FIXED">Fixed Price</option>
							<option value="HOURLY">Per Hour</option>
							<option value="STARTING_FROM">Starting From</option>

						</select>

					</div>

					<button type="submit" class="btn btn-primary">
						<i class="bi bi-plus-circle"></i> Add Service
					</button>

				</form>

			</div>
		</div>

		<!-- Existing Services -->

		<h4 class="mb-3">My Listed Services</h4>

		<div class="row">

			<c:choose>

				<c:when test="${empty services}">

					<div class="col-12">

						<div class="alert alert-info">You haven't added any services
							yet. Add your first service using the form above.</div>

					</div>

				</c:when>

				<c:otherwise>

					<c:forEach var="service" items="${services}">

						<div class="col-md-6 mb-4">

							<div class="card shadow-sm h-100">

								<div class="card-body">

									<h5 class="card-title">
										<c:out value="${service.categoryName}" />
									</h5>

									<p class="text-muted">
										<c:out value="${service.serviceDescription}" />
									</p>

									<h5 class="text-primary">
										₹
										<c:out value="${service.serviceCharge}" />
									</h5>

									<p>
										Charge Type:
										<c:out value="${service.chargeType}" />
									</p>

									<span
										class="badge
                                    ${service.active ? 'bg-success' : 'bg-secondary'}">

										${service.active ? 'Active' : 'Inactive'} </span>

									<div class="mt-3">

										<a
											href="${pageContext.request.contextPath}/provider/services/edit?serviceId=${service.serviceId}"
											class="btn btn-warning btn-sm"> <i
											class="bi bi-pencil-square"></i> Edit Service

										</a>

										<c:if test="${service.active}">

											<form
												action="${pageContext.request.contextPath}/provider/services/deactivate"
												method="post" class="d-inline"
												onsubmit="return confirm('Are you sure you want to deactivate this service?');">

												<input type="hidden" name="serviceId"
													value="${service.serviceId}">

												<button type="submit" class="btn btn-danger btn-sm">

													<i class="bi bi-eye-slash"></i> Deactivate

												</button>

											</form>

										</c:if>
										<c:if test="${not service.active}">

											<form
												action="${pageContext.request.contextPath}/provider/services/activate"
												method="post" class="d-inline"
												onsubmit="return confirm('Do you want to reactivate this service?');">

												<input type="hidden" name="serviceId"
													value="${service.serviceId}">

												<button type="submit" class="btn btn-success btn-sm">

													<i class="bi bi-arrow-counterclockwise"></i> Reactivate

												</button>

											</form>

										</c:if>

									</div>

								</div>

							</div>

						</div>

					</c:forEach>

				</c:otherwise>

			</c:choose>

		</div>

	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>