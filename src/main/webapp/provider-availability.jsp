<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Availability - FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<div class="container mt-5">

		<div class="d-flex justify-content-between align-items-center mb-4">
			<h2>Manage Availability</h2>

			<a href="${pageContext.request.contextPath}/provider-dashboard.jsp"
				class="btn btn-secondary"> <i class="bi bi-arrow-left"></i>
				Dashboard
			</a>
		</div>

		<!-- Success Message -->
		<c:if test="${not empty param.success}">
			<div class="alert alert-success alert-dismissible fade show"
				role="alert">

				<c:choose>
					<c:when test="${param.success == 'added'}">
                Availability added successfully!
            </c:when>

					<c:when test="${param.success == 'updated'}">
                Availability updated successfully!
            </c:when>
				</c:choose>

				<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			</div>
		</c:if>

		<!-- Error Message -->
		<c:if test="${not empty errorMessage}">
			<div class="alert alert-danger alert-dismissible fade show"
				role="alert">

				<c:out value="${errorMessage}" />

				<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
			</div>
		</c:if>

		<!-- Add Availability Form -->
		<div class="card shadow-sm mb-4">
			<div class="card-header">
				<h5 class="mb-0">Add Availability</h5>
			</div>

			<div class="card-body">

				<form
					action="${pageContext.request.contextPath}/provider/availability"
					method="post">

					<div class="row">

						<div class="col-md-4 mb-3">
							<label class="form-label">Day of Week</label> <select
								name="dayOfWeek" class="form-select" required>
								<option value="">Select Day</option>
								<option value="MONDAY">Monday</option>
								<option value="TUESDAY">Tuesday</option>
								<option value="WEDNESDAY">Wednesday</option>
								<option value="THURSDAY">Thursday</option>
								<option value="FRIDAY">Friday</option>
								<option value="SATURDAY">Saturday</option>
								<option value="SUNDAY">Sunday</option>
							</select>
						</div>

						<div class="col-md-4 mb-3">
							<label class="form-label">Start Time</label> <input type="time"
								name="startTime" class="form-control" required>
						</div>

						<div class="col-md-4 mb-3">
							<label class="form-label">End Time</label> <input type="time"
								name="endTime" class="form-control" required>
						</div>

					</div>

					<button type="submit" class="btn btn-primary">
						<i class="bi bi-plus-circle"></i> Add Availability
					</button>

				</form>

			</div>
		</div>

		<!-- Existing Availability -->
		<div class="card shadow-sm">

			<div class="card-header">
				<h5 class="mb-0">My Availability Schedule</h5>
			</div>

			<div class="card-body">

				<c:choose>

					<c:when test="${empty availabilityList}">
						<div class="alert alert-info">You haven't added any
							availability yet.</div>
					</c:when>

					<c:otherwise>

						<div class="table-responsive">

							<table class="table table-bordered table-hover">

								<thead class="table-dark">
									<tr>
										<th>Day</th>
										<th>Start Time</th>
										<th>End Time</th>
										<th>Status</th>
										<th>Action</th>
									</tr>
								</thead>

								<tbody>

									<c:forEach var="availability" items="${availabilityList}">

										<tr>
											<td><c:out value="${availability.dayOfWeek}" /></td>

											<td><c:out value="${availability.startTime}" /></td>

											<td><c:out value="${availability.endTime}" /></td>

											<td><c:choose>
													<c:when test="${availability.available}">
														<span class="badge bg-success"> Available </span>
													</c:when>

													<c:otherwise>
														<span class="badge bg-danger"> Unavailable </span>
													</c:otherwise>
												</c:choose></td>
											<td><a
												href="${pageContext.request.contextPath}/provider/availability/edit?availabilityId=${availability.availabilityId}"
												class="btn btn-sm btn-primary"> <i
													class="bi bi-pencil-square"></i> Edit

											</a></td>
										</tr>

									</c:forEach>

								</tbody>

							</table>

						</div>

					</c:otherwise>

				</c:choose>

			</div>
		</div>

	</div>

</body>
</html>