<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Services | FixNear</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>

<body>

	<div class="container mt-5">

		<h2 class="text-center mb-4">Explore Our Services</h2>
		<div class="row justify-content-center mb-4">
			<div class="col-md-6">
				<input type="text" id="serviceSearch"
					class="form-control form-control-lg"
					placeholder="Search services...">
			</div>
		</div>
		<div class="text-center mb-4">

			<a href="${pageContext.request.contextPath}/index.jsp"
				class="btn btn-outline-primary"> <i class="bi bi-house-door"></i>
				Back to Home

			</a>

		</div>

		<div class="row g-4">

			<c:forEach var="category" items="${categories}">

				<div class="col-md-4 service-card">

					<div class="card shadow-sm h-100">

						<div class="card-body">

							<h5 class="card-title">
								<c:out value="${category.categoryName}" />
							</h5>

							<p class="card-text">
								<c:out value="${category.description}" />
							</p>

							<a
								href="${pageContext.request.contextPath}/providers?categoryId=${category.categoryId}"
								class="btn btn-primary"> Explore Service <i
								class="bi bi-arrow-right"></i>
							</a>

						</div>

					</div>

				</div>

			</c:forEach>

			<c:if test="${empty categories}">

				<div class="col-12 text-center">

					<p>No services are currently available.</p>

				</div>

			</c:if>
			<div class="col-12 text-center mt-3" id="noResults"
				style="display: none;">

				<h5 class="text-muted">No matching services found.</h5>

				<p>Try searching with a different keyword.</p>
			</div>

		</div>

	</div>
	<script>
		const searchInput = document.getElementById("serviceSearch");
		const serviceCards = document.querySelectorAll(".service-card");
		const noResults = document.getElementById("noResults");

		searchInput
				.addEventListener(
						"input",
						function() {

							const searchValue = searchInput.value.toLowerCase()
									.trim();

							let visibleCount = 0;

							serviceCards
									.forEach(function(card) {

										const serviceName = card
												.querySelector(".card-title").textContent
												.toLowerCase();

										const description = card
												.querySelector(".card-text").textContent
												.toLowerCase();

										if (serviceName.includes(searchValue)
												|| description
														.includes(searchValue)) {

											card.style.display = "";
											visibleCount++;

										} else {

											card.style.display = "none";
										}
									});

							// Show message when no services match
							if (visibleCount === 0) {
								noResults.style.display = "block";
							} else {
								noResults.style.display = "none";
							}
						});
	</script>

</body>
</html>