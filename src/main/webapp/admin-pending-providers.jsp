<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Pending Providers | FixNear Admin</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-dark">
		<div class="container">

			<a class="navbar-brand fw-bold"
				href="${pageContext.request.contextPath}/admin/dashboard">
				FixNear Admin </a> <a href="${pageContext.request.contextPath}/logout"
				class="btn btn-outline-light btn-sm"> Logout </a>

		</div>
	</nav>

	<div class="container mt-5">

		<div class="d-flex justify-content-between align-items-center mb-4">

			<div>
				<h2>Pending Provider Verification</h2>
				<p class="text-muted">Review registered service providers before
					approving them.</p>
			</div>

			<a href="${pageContext.request.contextPath}/admin/dashboard"
				class="btn btn-outline-secondary"> <i class="bi bi-arrow-left"></i>
				Dashboard
			</a>

		</div>

		<c:if test="${param.success == 'verified'}">
			<div class="alert alert-success">Provider verified
				successfully!</div>
		</c:if>

		<c:if test="${param.success == 'rejected'}">
			<div class="alert alert-success">Provider rejected
				successfully.</div>
		</c:if>

		<c:choose>

			<c:when test="${empty providers}">

				<div class="alert alert-info text-center p-4">
					<i class="bi bi-info-circle fs-3"></i>
					<h5 class="mt-2">No Pending Providers</h5>
					<p class="mb-0">There are currently no providers waiting for
						verification.</p>
				</div>

			</c:when>

			<c:otherwise>

				<div class="row g-4">

					<c:forEach var="provider" items="${providers}">

						<div class="col-md-6 col-lg-4">

							<div class="card shadow-sm h-100">

								<div class="card-body">

									<div class="d-flex justify-content-between">

										<h5 class="card-title">
											<c:out value="${provider.businessName}" />
										</h5>

										<span class="badge bg-warning text-dark"> PENDING </span>

									</div>

									<hr>

									<p>
										<strong>Owner:</strong>
										<c:out value="${provider.fullName}" />
									</p>

									<p>
										<strong>Email:</strong>
										<c:out value="${provider.email}" />
									</p>

									<p>
										<strong>Mobile:</strong>
										<c:out value="${provider.mobile}" />
									</p>

									<p>
										<strong>Experience:</strong>
										<c:out value="${provider.experienceYears}" />
										years
									</p>

									<p>
										<strong>Description:</strong>
										<c:out value="${provider.description}" />
									</p>

									<div class="d-flex gap-2 mt-4">

										<form
											action="${pageContext.request.contextPath}/admin/providers/status"
											method="post" class="flex-fill">

											<input type="hidden" name="providerId"
												value="${provider.providerId}"> <input type="hidden"
												name="status" value="VERIFIED">

											<button type="submit" class="btn btn-success w-100">
												<i class="bi bi-check-circle"></i> Verify
											</button>

										</form>

										<form
											action="${pageContext.request.contextPath}/admin/providers/status"
											method="post" class="flex-fill"
											onsubmit="return confirm('Are you sure you want to reject this provider?');">

											<input type="hidden" name="providerId"
												value="${provider.providerId}"> <input type="hidden"
												name="status" value="REJECTED">

											<button type="submit" class="btn btn-danger w-100">
												<i class="bi bi-x-circle"></i> Reject
											</button>

										</form>

									</div>

								</div>

							</div>

						</div>

					</c:forEach>

				</div>

			</c:otherwise>

		</c:choose>

	</div>

</body>
</html>