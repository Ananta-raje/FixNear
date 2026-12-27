<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Explore Services | FixNear</title>

<style>
:root {
	--primary: #4f46e5;
	--primary-dark: #4338ca;
	--navy: #172554;
	--background: #f8fafc;
	--white: #ffffff;
	--dark: #111827;
	--text: #374151;
	--muted: #6b7280;
	--border: #e5e7eb;
	--shadow: 0 8px 25px rgba(15, 23, 42, 0.05);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	background: var(--background);
	color: var(--text);
	font-family: Arial, Helvetica, sans-serif;
}

a {
	text-decoration: none;
}

/* NAVBAR */
.navbar {
	background: var(--white);
	border-bottom: 1px solid var(--border);
	padding: 15px 0;
}

.nav-container {
	width: min(1160px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
}

.brand {
	display: flex;
	align-items: center;
	gap: 10px;
	color: var(--navy);
	font-size: 24px;
	font-weight: 800;
}

.brand-icon {
	width: 40px;
	height: 40px;
	display: grid;
	place-items: center;
	border-radius: 11px;
	background: var(--primary);
	color: white;
	font-size: 21px;
}

.nav-actions {
	display: flex;
	align-items: center;
	gap: 12px;
}

.nav-link {
	padding: 10px 16px;
	border: 1px solid var(--border);
	border-radius: 9px;
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	transition: 0.2s;
}

.nav-link:hover {
	color: var(--primary);
	border-color: var(--primary);
	background: #eef2ff;
}

/* MAIN */
.container {
	width: min(1160px, 92%);
	margin: 38px auto 55px;
}

/* HERO */
.hero {
	position: relative;
	overflow: hidden;
	padding: 42px;
	border-radius: 19px;
	background: linear-gradient(115deg, #172554, #3730a3 65%, #4f46e5);
	color: white;
	margin-bottom: 35px;
	box-shadow: 0 12px 30px rgba(49, 46, 129, 0.14);
}

.hero::before {
	content: "";
	position: absolute;
	width: 320px;
	height: 320px;
	right: -90px;
	top: -170px;
	border: 1px solid rgba(255, 255, 255, 0.13);
	border-radius: 50%;
}

.hero-content {
	position: relative;
	z-index: 1;
	max-width: 600px;
}

.hero-badge {
	display: inline-block;
	padding: 7px 12px;
	border-radius: 30px;
	background: rgba(255, 255, 255, 0.13);
	color: #e0e7ff;
	font-size: 11px;
	font-weight: 800;
	letter-spacing: 1px;
	margin-bottom: 17px;
}

.hero h1 {
	font-size: 32px;
	line-height: 1.3;
	margin-bottom: 12px;
	letter-spacing: -0.6px;
}

.hero p {
	color: #c7d2fe;
	font-size: 14px;
	line-height: 1.8;
	max-width: 480px;
}

/* SEARCH */
.search-section {
	margin-bottom: 35px;
}

.search-heading {
	margin-bottom: 17px;
}

.search-heading h2 {
	color: var(--dark);
	font-size: 20px;
	margin-bottom: 6px;
}

.search-heading p {
	color: var(--muted);
	font-size: 13px;
}

.search-box {
	display: flex;
	align-items: center;
	gap: 12px;
	max-width: 650px;
	padding: 8px 10px 8px 17px;
	background: white;
	border: 1px solid var(--border);
	border-radius: 12px;
	box-shadow: var(--shadow);
	transition: 0.2s;
}

.search-box:focus-within {
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.10);
}

.search-icon {
	color: var(--primary);
	font-size: 20px;
}

.search-box input {
	flex: 1;
	min-width: 0;
	height: 42px;
	border: none;
	outline: none;
	color: var(--dark);
	font-family: inherit;
	font-size: 14px;
}

.search-box input::placeholder {
	color: #9ca3af;
}

.clear-btn {
	border: none;
	background: transparent;
	color: var(--muted);
	cursor: pointer;
	font-size: 19px;
	padding: 5px;
	display: none;
}

.clear-btn:hover {
	color: var(--red, #dc2626);
}

/* SECTION HEADING */
.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
	margin-bottom: 20px;
}

.section-heading h2 {
	color: var(--dark);
	font-size: 21px;
	margin-bottom: 5px;
}

.section-heading p {
	color: var(--muted);
	font-size: 13px;
}

.result-count {
	color: var(--primary);
	font-size: 12px;
	font-weight: 800;
	background: #eef2ff;
	padding: 8px 12px;
	border-radius: 20px;
	white-space: nowrap;
}

/* SERVICE GRID */
.service-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 21px;
}

.service-card {
	min-width: 0;
	background: var(--white);
	border: 1px solid var(--border);
	border-radius: 15px;
	padding: 25px;
	display: flex;
	flex-direction: column;
	min-height: 225px;
	box-shadow: var(--shadow);
	transition: 0.25s;
}

.service-card:hover {
	transform: translateY(-4px);
	border-color: #c7d2fe;
	box-shadow: 0 13px 30px rgba(15, 23, 42, 0.08);
}

.service-icon {
	width: 49px;
	height: 49px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 24px;
	margin-bottom: 19px;
}

.service-card h3 {
	color: var(--dark);
	font-size: 17px;
	margin-bottom: 9px;
}

.service-card p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
	margin-bottom: 20px;
}

.explore-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 9px;
	width: fit-content;
	margin-top: auto;
	padding: 11px 16px;
	border-radius: 8px;
	background: var(--primary);
	color: white;
	font-size: 12px;
	font-weight: 800;
	transition: 0.2s;
}

.explore-btn:hover {
	background: var(--primary-dark);
	color: white;
	gap: 13px;
}

/* EMPTY STATES */
.empty-state {
	grid-column: 1/-1;
	text-align: center;
	padding: 55px 20px;
	background: white;
	border: 1px dashed #cbd5e1;
	border-radius: 15px;
}

.empty-icon {
	font-size: 40px;
	margin-bottom: 15px;
}

.empty-state h3 {
	color: var(--dark);
	font-size: 18px;
	margin-bottom: 9px;
}

.empty-state p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
}

/* FOOTER */
.footer {
	background: white;
	border-top: 1px solid var(--border);
	padding: 22px 0;
}

.footer-content {
	width: min(1160px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	gap: 12px;
	color: var(--muted);
	font-size: 12px;
}

/* RESPONSIVE */
@media ( max-width : 900px) {
	.service-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
}

@media ( max-width : 600px) {
	.navbar {
		padding: 12px 0;
	}
	.brand {
		font-size: 21px;
	}
	.brand-icon {
		width: 36px;
		height: 36px;
	}
	.nav-link {
		padding: 9px 11px;
		font-size: 11px;
	}
	.container {
		margin-top: 25px;
	}
	.hero {
		padding: 30px 23px;
	}
	.hero h1 {
		font-size: 25px;
	}
	.search-box {
		gap: 8px;
		padding-left: 12px;
	}
	.service-grid {
		grid-template-columns: 1fr;
	}
	.service-card {
		min-height: 205px;
	}
	.section-heading {
		align-items: flex-start;
	}
	.footer-content {
		flex-direction: column;
		text-align: center;
	}
}

@media ( max-width : 360px) {
	.nav-container {
		flex-wrap: wrap;
	}
	.nav-actions {
		width: 100%;
	}
}
</style>

</head>

<body>

	<!-- NAVBAR -->

	<header class="navbar">

		<div class="nav-container">

			<a href="${pageContext.request.contextPath}/index.jsp" class="brand">

				<span class="brand-icon">&#9733;</span> FixNear

			</a>

			<div class="nav-actions">

				<c:choose>

					<c:when test="${sessionScope.role == 'CUSTOMER'}">
						<a
							href="${pageContext.request.contextPath}/customer-dashboard.jsp"
							class="nav-link"> &#8592; Dashboard </a>
					</c:when>

					<c:when test="${sessionScope.role == 'PROVIDER'}">
						<a
							href="${pageContext.request.contextPath}/provider-dashboard.jsp"
							class="nav-link"> &#8592; Dashboard </a>
					</c:when>

					<c:when test="${sessionScope.role == 'ADMIN'}">
						<a href="${pageContext.request.contextPath}/admin/dashboard"
							class="nav-link"> &#8592; Dashboard </a>
					</c:when>

					<c:otherwise>
						<a href="${pageContext.request.contextPath}/index.jsp"
							class="nav-link"> &#8592; Home </a>
					</c:otherwise>

				</c:choose>

			</div>

		</div>

	</header>

	<main class="container">

		<!-- HERO -->

		<section class="hero">

			<div class="hero-content">

				<div class="hero-badge">FIXNEAR SERVICES</div>

				<h1>Find the right professional for every need.</h1>

				<p>From home repairs to everyday maintenance, discover local
					service professionals and find the right expert for your
					requirements.</p>

			</div>

		</section>

		<!-- SEARCH -->

		<section class="search-section">

			<div class="search-heading">

				<h2>What service do you need?</h2>

				<p>Search by service name or description.</p>

			</div>

			<div class="search-box">

				<span class="search-icon">&#128269;</span> <input type="text"
					id="serviceSearch"
					placeholder="Try electrician, plumbing, AC repair..."
					value="<c:out value='${param.search}'/>" autocomplete="off"
					aria-label="Search services">

				<button type="button" id="clearSearch" class="clear-btn"
					aria-label="Clear search">&times;</button>

			</div>

		</section>

		<!-- SERVICE CATEGORIES -->

		<section>

			<div class="section-heading">

				<div>
					<h2>Available Services</h2>
					<p>Choose a category to explore available professionals.</p>
				</div>

				<span class="result-count" id="resultCount"> 0 Services </span>

			</div>

			<div class="service-grid" id="serviceGrid">

				<c:forEach var="category" items="${categories}">

					<article class="service-card">

						<div class="service-icon" aria-hidden="true">&#128736;</div>

						<h3 class="card-title">
							<c:out value="${category.categoryName}" />
						</h3>

						<p class="card-text">
							<c:out value="${category.description}" />
						</p>

						<a
							href="${pageContext.request.contextPath}/providers?categoryId=${category.categoryId}"
							class="explore-btn"> Explore Service &#8594; </a>

					</article>

				</c:forEach>

				<c:if test="${empty categories}">

					<div class="empty-state" id="emptyCategories">

						<div class="empty-icon">&#128221;</div>

						<h3>No services available yet</h3>

						<p>There are currently no active service categories. Please
							check again later.</p>

					</div>

				</c:if>

				<div class="empty-state" id="noResults" style="display: none;">

					<div class="empty-icon">&#128269;</div>

					<h3>No matching services found</h3>

					<p>We couldn't find a service matching your search. Try another
						keyword.</p>

				</div>

			</div>

		</section>

	</main>

	<!-- FOOTER -->

	<footer class="footer">

		<div class="footer-content">

			<span>&copy; 2026 FixNear. All rights reserved.</span> <span>Connecting
				you with trusted local professionals.</span>

		</div>

	</footer>

	<!-- SEARCH FUNCTIONALITY -->

	<script>
		document.addEventListener("DOMContentLoaded", function() {

			const searchInput = document.getElementById("serviceSearch");
			const serviceCards = document.querySelectorAll(".service-card");
			const noResults = document.getElementById("noResults");
			const clearButton = document.getElementById("clearSearch");
			const resultCount = document.getElementById("resultCount");

			function filterServices() {

				const searchValue = searchInput.value.toLowerCase().trim();

				let visibleCount = 0;

				serviceCards
						.forEach(function(card) {

							const serviceName = card
									.querySelector(".card-title").textContent
									.toLowerCase();

							const description = card
									.querySelector(".card-text").textContent
									.toLowerCase();

							const matches = serviceName.includes(searchValue)
									|| description.includes(searchValue);

							if (matches) {
								card.style.display = "";
								visibleCount++;
							} else {
								card.style.display = "none";
							}

						});

				if (noResults) {
					noResults.style.display = serviceCards.length > 0
							&& visibleCount === 0 ? "block" : "none";
				}

				resultCount.textContent = visibleCount
						+ (visibleCount === 1 ? " Service" : " Services");

				clearButton.style.display = searchValue.length > 0 ? "block"
						: "none";
			}

			searchInput.addEventListener("input", filterServices);

			clearButton.addEventListener("click", function() {

				searchInput.value = "";
				filterServices();
				searchInput.focus();

			});

			// Apply homepage search automatically on page load.
			filterServices();

		});
	</script>

</body>
</html>