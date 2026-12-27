<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Book Service | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f4f7fc;
}

.booking-card {
	max-width: 650px;
	margin: 50px auto;
	padding: 30px;
	background: white;
	border-radius: 15px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
}

.service-details {
	background: #eef3ff;
	padding: 20px;
	border-radius: 10px;
	margin-bottom: 25px;
}
</style>
</head>

<body>

	<div class="container">

		<div class="booking-card">

			<h2 class="mb-4 text-center">Book Your Service</h2>

			<div class="service-details">

				<h4>
					<%=org.apache.taglibs.standard.functions.Functions.escapeXml(String.valueOf(request.getAttribute("service") != null
				? ((com.fixnear.model.ProviderService) request.getAttribute("service")).getBusinessName()
				: ""))%>
				</h4>

				<p>
					<strong>Provider:</strong> ${service.fullName}
				</p>

				<p>
					<strong>Service:</strong> ${service.serviceDescription}
				</p>

				<p>
					<strong>Service Charge:</strong> ₹${service.serviceCharge}
					(${service.chargeType})
				</p>

			</div>

			<form
				action="${pageContext.request.contextPath}/customer/book-service/submit"
				method="post">

				<input type="hidden" name="serviceId" value="${service.serviceId}">

				<div class="mb-3">
					<label class="form-label">Booking Date</label> <input type="date"
						name="bookingDate" id="bookingDate" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Booking Time</label> <input type="time"
						name="bookingTime" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Service Address</label>
					<textarea name="serviceAddress" class="form-control" rows="3"
						placeholder="Enter your complete address" required></textarea>
				</div>

				<div class="mb-3">
					<label class="form-label">Additional Notes (Optional)</label>
					<textarea name="customerNotes" class="form-control" rows="3"
						placeholder="Describe your problem, if any"></textarea>
				</div>

				<button type="submit" class="btn btn-primary w-100">
					Confirm Booking</button>

				<a href="${pageContext.request.contextPath}/services"
					class="btn btn-outline-secondary w-100 mt-2"> Cancel </a>

			</form>

		</div>

	</div>

	<script>
		const dateInput = document.getElementById("bookingDate");

		const today = new Date();
		const localDate = new Date(today.getTime() - today.getTimezoneOffset()
				* 60000).toISOString().split("T")[0];

		dateInput.min = localDate;
	</script>

</body>
</html>