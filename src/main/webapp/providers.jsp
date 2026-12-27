<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Available Providers | FixNear</title>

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
	--green: #15803d;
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

/* PAGE HEADER */
.page-header {
	margin-bottom: 30px;
}

.eyebrow {
	color: var(--primary);
	font-size: 11px;
	font-weight: 800;
	letter-spacing: 1.2px;
	margin-bottom: 10px;
}

.page-header h1 {
	color: var(--dark);
	font-size: 29px;
	margin-bottom: 10px;
}

.page-header p {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.7;
}

/* PROVIDER GRID */
.provider-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 22px;
}

/* PROVIDER CARD */
.provider-card {
	min-width: 0;
	background: var(--white);
	border: 1px solid var(--border);
	border-radius: 16px;
	overflow: hidden;
	box-shadow: var(--shadow);
	transition: 0.25s;
}

.provider-card:hover {
	transform: translateY(-4px);
	border-color: #c7d2fe;
	box-shadow: 0 13px 30px rgba(15, 23, 42, 0.08);
}

.card-top {
	padding: 23px 23px 18px;
	border-bottom: 1px solid var(--border);
}

.provider-heading {
	display: flex;
	align-items: center;
	gap: 13px;
}

.provider-avatar {
	flex-shrink: 0;
	width: 48px;
	height: 48px;
	display: grid;
	place-items: center;
	border-radius: 13px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 23px;
}

.provider-name {
	min-width: 0;
}

.provider-name h2 {
	color: var(--dark);
	font-size: 16px;
	line-height: 1.4;
	overflow-wrap: anywhere;
	margin-bottom: 4px;
}

.provider-name p {
	color: var(--muted);
	font-size: 12px;
	overflow-wrap: anywhere;
}

.verified-badge {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	margin-top: 14px;
	padding: 6px 10px;
	border-radius: 20px;
	background: #f0fdf4;
	color: var(--green);
	font-size: 10px;
	font-weight: 800;
}

/* CARD BODY */
.card-body {
	padding: 21px 23px;
}

.description {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
	min-height: 44px;
	margin-bottom: 19px;
}

.info-label {
	color: var(--muted);
	font-size: 11px;
	font-weight: 700;
	margin-bottom: 6px;
}

.service-description {
	color: var(--text);
	font-size: 13px;
	line-height: 1.6;
	margin-bottom: 19px;
}

/* EXPERIENCE AND RATING */
.details-row {
	display: flex;
	justify-content: space-between;
	gap: 12px;
	padding: 14px 0;
	border-top: 1px solid var(--border);
	border-bottom: 1px solid var(--border);
	margin-bottom: 17px;
}

.detail-item {
	min-width: 0;
}

.detail-item strong {
	display: block;
	color: var(--dark);
	font-size: 14px;
	margin-bottom: 5px;
}

.detail-item span {
	color: var(--muted);
	font-size: 11px;
}

.rating {
	color: #d97706 !important;
}

.rating-star {
	color: #f59e0b;
}

/* PRICE */
.price-box {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 10px;
	margin-bottom: 19px;
}

.price-label {
	color: var(--muted);
	font-size: 12px;
}

.price {
	color: var(--green);
	font-size: 21px;
	font-weight: 800;
}

.charge-type {
	color: var(--muted);
	font-size: 11px;
	font-weight: 500;
}

/* BOOK BUTTON */
.book-btn {
	width: 100%;
	min-height: 44px;
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 9px;
	padding: 12px 16px;
	border: 1px solid var(--primary);
	border-radius: 9px;
	background: var(--primary);
	color: white;
	font-size: 13px;
	font-weight: 800;
	transition: 0.2s;
}

.book-btn:hover {
	background: var(--primary-dark);
	border-color: var(--primary-dark);
	color: white;
}

/* EMPTY STATE */
.empty-state {
	grid-column: 1/-1;
	padding: 65px 20px;
	text-align: center;
	background: white;
	border: 1px dashed #cbd5e1;
	border-radius: 16px;
}

.empty-icon {
	font-size: 42px;
	margin-bottom: 17px;
}

.empty-state h2 {
	color: var(--dark);
	font-size: 19px;
	margin-bottom: 10px;
}

.empty-state p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
	margin-bottom: 22px;
}

/* BACK BUTTON */
.back-section {
	display: flex;
	justify-content: center;
	margin-top: 35px;
}

.back-btn {
	display: inline-flex;
	align-items: center;
	gap: 9px;
	padding: 12px 19px;
	border: 1px solid var(--border);
	border-radius: 9px;
	background: white;
	color: var(--text);
	font-size: 13px;
	font-weight: 800;
	transition: 0.2s;
}

.back-btn:hover {
	color: var(--primary);
	border-color: var(--primary);
	background: #eef2ff;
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
@media ( max-width : 950px) {
	.provider-grid {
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
		margin-top: 27px;
	}
	.page-header h1 {
		font-size: 25px;
	}
	.provider-grid {
		grid-template-columns: 1fr;
	}
	.provider-card {
		max-width: 100%;
	}
	.footer-content {
		flex-direction: column;
		text-align: center;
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

			</a> <a href="${pageContext.request.contextPath}/services"
				class="nav-link"> &#8592; All Services </a>

		</div>

	</header>

	<main class="container">

		<!-- PAGE HEADER -->

		<section class="page-header">

			<div class="eyebrow">FIND YOUR PROFESSIONAL</div>

			<h1>Available Service Providers</h1>

			<p>Explore verified professionals, compare their experience and
				pricing, and book the service you need.</p>

		</section>

		<!-- PROVIDER LIST -->

		<section class="provider-grid">

			<c:forEach var="provider" items="${providers}">

				<article class="provider-card">

					<!-- PROVIDER HEADER -->

					<div class="card-top">

						<div class="provider-heading">

							<div class="provider-avatar">&#128100;</div>

							<div class="provider-name">

								<h2>
									<c:out value="${provider.businessName}" />
								</h2>

								<p>
									<c:out value="${provider.fullName}" />
								</p>

							</div>

						</div>

						<span class="verified-badge"> &#10003; Verified
							Professional </span>

					</div>

					<!-- PROVIDER DETAILS -->

					<div class="card-body">

						<p class="description">
							<c:out value="${provider.description}" />
						</p>

						<div class="info-label">SERVICE PROVIDED</div>

						<p class="service-description">
							<c:out value="${provider.serviceDescription}" />
						</p>

						<!-- EXPERIENCE AND RATING -->

						<div class="details-row">

							<div class="detail-item">

								<strong> <c:out value="${provider.experienceYears}" />
									Years
								</strong> <span>Experience</span>

							</div>

							<div class="detail-item">

								<strong class="rating"> <span class="rating-star">&#9733;</span>

									<c:out value="${provider.averageRating}" />

								</strong> <span> <c:out value="${provider.totalReviews}" />
									Reviews
								</span>

							</div>

						</div>

						<!-- PRICE -->

						<div class="price-box">

							<span class="price-label"> Service Charge </span>

							<div class="price">

								&#8377;
								<c:out value="${provider.serviceCharge}" />

								<span class="charge-type"> / <c:out
										value="${provider.chargeType}" />
								</span>

							</div>

						</div>

						<!-- BOOK NOW -->

						<a
							href="${pageContext.request.contextPath}/customer/book-service?serviceId=${provider.serviceId}"
							class="book-btn"> &#128197; Book Now </a>

					</div>

				</article>

			</c:forEach>

			<!-- EMPTY STATE -->

			<c:if test="${empty providers}">

				<div class="empty-state">

					<div class="empty-icon">&#128100;</div>

					<h2>No Verified Providers Available</h2>

					<p>Currently, there are no verified service providers available
						in this category. Please check again later.</p>

					<a href="${pageContext.request.contextPath}/services"
						class="back-btn"> &#8592; Explore Other Services </a>

				</div>

			</c:if>

		</section>

		<!-- BACK TO SERVICES -->

		<div class="back-section">

			<a href="${pageContext.request.contextPath}/services"
				class="back-btn"> &#8592; Back to Services </a>

		</div>

	</main>

	<!-- FOOTER -->

	<footer class="footer">

		<div class="footer-content">

			<span>&copy; 2026 FixNear. All rights reserved.</span> <span>Connecting
				you with trusted local professionals.</span>

		</div>

	</footer>

</body>
</html>