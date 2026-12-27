<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Availability - FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<div class="container mt-5">

		<div class="card shadow mx-auto" style="max-width: 650px;">

			<div class="card-header">
				<h4 class="mb-0">Edit Availability</h4>
			</div>

			<div class="card-body">

				<form
					action="${pageContext.request.contextPath}/provider/availability/update"
					method="post">

					<input type="hidden" name="availabilityId"
						value="${availability.availabilityId}">

					<div class="mb-3">
						<label class="form-label">Day of Week</label> <select
							name="dayOfWeek" class="form-select" required>

							<option value="MONDAY"
								${availability.dayOfWeek == 'MONDAY' ? 'selected' : ''}>
								Monday</option>

							<option value="TUESDAY"
								${availability.dayOfWeek == 'TUESDAY' ? 'selected' : ''}>
								Tuesday</option>

							<option value="WEDNESDAY"
								${availability.dayOfWeek == 'WEDNESDAY' ? 'selected' : ''}>
								Wednesday</option>

							<option value="THURSDAY"
								${availability.dayOfWeek == 'THURSDAY' ? 'selected' : ''}>
								Thursday</option>

							<option value="FRIDAY"
								${availability.dayOfWeek == 'FRIDAY' ? 'selected' : ''}>
								Friday</option>

							<option value="SATURDAY"
								${availability.dayOfWeek == 'SATURDAY' ? 'selected' : ''}>
								Saturday</option>

							<option value="SUNDAY"
								${availability.dayOfWeek == 'SUNDAY' ? 'selected' : ''}>
								Sunday</option>

						</select>
					</div>

					<div class="mb-3">
						<label class="form-label">Start Time</label> <input type="time"
							name="startTime" class="form-control"
							value="${availability.startTime}" required>
					</div>

					<div class="mb-3">
						<label class="form-label">End Time</label> <input type="time"
							name="endTime" class="form-control"
							value="${availability.endTime}" required>
					</div>

					<div class="mb-3">
						<label class="form-label">Availability Status</label> <select
							name="available" class="form-select" required>

							<option value="true" ${availability.available ? 'selected' : ''}>
								Available</option>

							<option value="false"
								${!availability.available ? 'selected' : ''}>
								Unavailable</option>

						</select>
					</div>

					<button type="submit" class="btn btn-primary">Update
						Availability</button>

					<a href="${pageContext.request.contextPath}/provider/availability"
						class="btn btn-secondary"> Cancel </a>

				</form>

			</div>
		</div>

	</div>

</body>
</html>