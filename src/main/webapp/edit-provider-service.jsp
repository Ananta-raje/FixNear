<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Service | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<nav class="navbar navbar-dark bg-primary">
		<div class="container">
			<a class="navbar-brand fw-bold"
				href="${pageContext.request.contextPath}/provider-dashboard.jsp">
				FixNear Provider </a>
		</div>
	</nav>

	<div class="container py-5">

		<div class="card shadow-sm mx-auto" style="max-width: 650px;">

			<div class="card-header bg-white">
				<h4 class="mb-0">Edit Service</h4>
			</div>

			<div class="card-body">

				<form
					action="${pageContext.request.contextPath}/provider/services/update"
					method="post">

					<input type="hidden" name="serviceId"
						value="${providerService.serviceId}">

					<div class="mb-3">

						<label class="form-label">Service Category</label> <select
							name="categoryId" class="form-select" required>

							<c:forEach var="category" items="${categories}">

								<option value="${category.categoryId}"
									${category.categoryId == providerService.categoryId ? 'selected' : ''}>

									<c:out value="${category.categoryName}" />

								</option>

							</c:forEach>

						</select>

					</div>

					<div class="mb-3">

						<label class="form-label">Service Description</label>

						<textarea name="serviceDescription" class="form-control" rows="4"
							minlength="10" maxlength="1000" required><c:out
								value="${providerService.serviceDescription}" /></textarea>

					</div>

					<div class="mb-3">

						<label class="form-label">Service Charge (₹)</label> <input
							type="number" name="serviceCharge" class="form-control"
							min="0.01" step="0.01" value="${providerService.serviceCharge}"
							required>

					</div>

					<div class="mb-3">

						<label class="form-label">Charge Type</label> <select
							name="chargeType" class="form-select" required>

							<option value="FIXED"
								${providerService.chargeType == 'FIXED' ? 'selected' : ''}>
								Fixed Price</option>

							<option value="HOURLY"
								${providerService.chargeType == 'HOURLY' ? 'selected' : ''}>
								Per Hour</option>

							<option value="STARTING_FROM"
								${providerService.chargeType == 'STARTING_FROM' ? 'selected' : ''}>
								Starting From</option>

						</select>

					</div>

					<button type="submit" class="btn btn-primary">Update
						Service</button>

					<a href="${pageContext.request.contextPath}/provider/services"
						class="btn btn-secondary"> Cancel </a>

				</form>

			</div>
		</div>

	</div>

</body>
</html>