<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Provider Registration | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>

<body class="bg-light">

	<div class="container mt-5 mb-5">

		<div class="row justify-content-center">

			<div class="col-md-7">

				<div class="card shadow">

					<div class="card-body p-4">

						<h2 class="text-center mb-4">Become a Service Provider</h2>

						<p class="text-center text-muted">Register your business on
							FixNear.</p>

						<!-- Error Message -->
						<c:if test="${not empty errorMessage}">
							<div class="alert alert-danger">
								<c:out value="${errorMessage}" />
							</div>
						</c:if>

						<form
							action="${pageContext.request.contextPath}/provider-register"
							method="post">

							<h5 class="mb-3">Personal Information</h5>

							<div class="mb-3">
								<label class="form-label">Full Name</label> <input type="text"
									name="fullName" class="form-control" required maxlength="100">
							</div>

							<div class="mb-3">
								<label class="form-label">Email Address</label> <input
									type="email" name="email" class="form-control" required
									maxlength="150">
							</div>

							<div class="mb-3">
								<label class="form-label">Mobile Number</label> <input
									type="tel" name="mobile" class="form-control"
									pattern="[6-9][0-9]{9}" maxlength="10"
									placeholder="10-digit mobile number" required>
							</div>

							<div class="mb-4">
								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control"
									minlength="8" required>
							</div>

							<hr>

							<h5 class="mb-3">Business Information</h5>

							<div class="mb-3">
								<label class="form-label">Business Name</label> <input
									type="text" name="businessName" class="form-control"
									maxlength="150" placeholder="Example: Raj Electrical Services"
									required>
							</div>

							<div class="mb-3">
								<label class="form-label">Business Description</label>
								<textarea name="description" class="form-control" rows="3"
									maxlength="2000" placeholder="Describe your services..."></textarea>
							</div>

							<div class="mb-4">
								<label class="form-label">Years of Experience</label> <input
									type="number" name="experienceYears" class="form-control"
									min="0" max="60" required>
							</div>

							<button type="submit" class="btn btn-primary w-100">
								Register as Provider</button>

						</form>

						<div class="text-center mt-3">
							<a href="${pageContext.request.contextPath}/login.jsp">
								Already registered? Login </a>
						</div>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>