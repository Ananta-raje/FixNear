<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard | FixNear</title>

<style>
:root {
	--primary: #4f46e5;
	--primary-dark: #4338ca;
	--navy: #172554;
	--sidebar: #111827;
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
	font-family: Arial, Helvetica, sans-serif;
	color: var(--text);
}

a {
	text-decoration: none;
}

/* TOP NAVBAR */
.navbar {
	height: 70px;
	background: white;
	border-bottom: 1px solid var(--border);
	display: flex;
	align-items: center;
	position: sticky;
	top: 0;
	z-index: 100;
}

.nav-container {
	width: 100%;
	padding: 0 35px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
}

.brand {
	display: flex;
	align-items: center;
	gap: 11px;
	color: var(--navy);
	font-size: 23px;
	font-weight: 800;
}

.brand-icon {
	width: 39px;
	height: 39px;
	display: grid;
	place-items: center;
	border-radius: 11px;
	background: var(--primary);
	color: white;
	font-size: 19px;
}

.admin-label {
	color: var(--muted);
	font-size: 12px;
	font-weight: 600;
	margin-left: 5px;
}

.profile-area {
	display: flex;
	align-items: center;
	gap: 13px;
}

.admin-avatar {
	width: 38px;
	height: 38px;
	display: grid;
	place-items: center;
	border-radius: 50%;
	background: #eef2ff;
	color: var(--primary);
	font-weight: 800;
}

.welcome-text {
	color: var(--muted);
	font-size: 11px;
	margin-bottom: 3px;
}

.admin-name {
	color: var(--dark);
	font-size: 13px;
	font-weight: 800;
}

.logout-btn {
	padding: 9px 14px;
	border: 1px solid #fecaca;
	border-radius: 8px;
	color: #dc2626;
	font-size: 12px;
	font-weight: 700;
	transition: 0.2s;
}

.logout-btn:hover {
	background: #fef2f2;
	border-color: #dc2626;
}

/* LAYOUT */
.layout {
	display: flex;
	min-height: calc(100vh - 70px);
}

/* SIDEBAR */
.sidebar {
	width: 245px;
	flex-shrink: 0;
	background: var(--sidebar);
	padding: 30px 17px;
}

.sidebar-heading {
	padding: 0 12px;
	margin-bottom: 15px;
	color: #9ca3af;
	font-size: 10px;
	font-weight: 800;
	letter-spacing: 1.2px;
}

.sidebar-link {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 13px 14px;
	margin-bottom: 7px;
	border-radius: 9px;
	color: #d1d5db;
	font-size: 12px;
	font-weight: 700;
	transition: 0.2s;
}

.sidebar-link:hover, .sidebar-link.active {
	background: #312e81;
	color: white;
}

.sidebar-icon {
	width: 20px;
	text-align: center;
	font-size: 17px;
}

.sidebar-note {
	margin-top: 35px;
	padding: 15px;
	border: 1px solid #374151;
	border-radius: 10px;
	color: #9ca3af;
	font-size: 11px;
	line-height: 1.7;
}

.sidebar-note strong {
	display: block;
	margin-bottom: 5px;
	color: white;
	font-size: 12px;
}

/* MAIN CONTENT */
.main-content {
	flex: 1;
	min-width: 0;
	padding: 38px;
}

.eyebrow {
	color: var(--primary);
	font-size: 10px;
	font-weight: 800;
	letter-spacing: 1.2px;
	margin-bottom: 9px;
}

.page-heading {
	margin-bottom: 30px;
}

.page-heading h1 {
	color: var(--dark);
	font-size: 28px;
	margin-bottom: 9px;
}

.page-heading p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
}

/* WELCOME BANNER */
.welcome-banner {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	padding: 26px 30px;
	margin-bottom: 32px;
	border-radius: 14px;
	background: linear-gradient(120deg, #312e81, #4f46e5);
	color: white;
}

.banner-content h2 {
	font-size: 19px;
	margin-bottom: 8px;
}

.banner-content p {
	color: #e0e7ff;
	font-size: 12px;
	line-height: 1.7;
}

.banner-icon {
	font-size: 43px;
	opacity: 0.9;
}

/* SECTION */
.section-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 12px;
	margin-bottom: 18px;
}

.section-header h2 {
	color: var(--dark);
	font-size: 18px;
}

.section-label {
	padding: 6px 10px;
	border-radius: 20px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 10px;
	font-weight: 800;
}

/* FEATURE CARDS */
.cards-grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 20px;
}

.feature-card {
	min-width: 0;
	display: flex;
	flex-direction: column;
	padding: 23px;
	border: 1px solid var(--border);
	border-radius: 13px;
	background: white;
	box-shadow: var(--shadow);
	transition: 0.2s;
}

.feature-card:hover {
	transform: translateY(-4px);
	border-color: #c7d2fe;
	box-shadow: 0 13px 28px rgba(15, 23, 42, 0.08);
}

.card-icon {
	width: 49px;
	height: 49px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	font-size: 23px;
	margin-bottom: 19px;
}

.icon-purple {
	background: #eef2ff;
	color: #4f46e5;
}

.icon-green {
	background: #dcfce7;
	color: #15803d;
}

.icon-orange {
	background: #ffedd5;
	color: #c2410c;
}

.feature-card h3 {
	color: var(--dark);
	font-size: 15px;
	margin-bottom: 10px;
}

.feature-card p {
	min-height: 55px;
	color: var(--muted);
	font-size: 12px;
	line-height: 1.8;
	margin-bottom: 20px;
}

.card-action {
	width: 100%;
	display: inline-flex;
	justify-content: center;
	align-items: center;
	gap: 8px;
	margin-top: auto;
	padding: 12px 14px;
	border: 1px solid transparent;
	border-radius: 8px;
	background: var(--primary);
	color: white;
	font-size: 11px;
	font-weight: 800;
	transition: 0.2s;
}

.card-action:hover {
	background: var(--primary-dark);
	color: white;
}

.disabled-action {
	background: #f3f4f6;
	border-color: var(--border);
	color: #9ca3af;
	cursor: not-allowed;
}

/* INFO SECTION */
.info-box {
	display: flex;
	align-items: flex-start;
	gap: 13px;
	margin-top: 30px;
	padding: 18px 20px;
	border: 1px solid #c7d2fe;
	border-radius: 11px;
	background: #eef2ff;
}

.info-icon {
	color: var(--primary);
	font-size: 20px;
}

.info-box h4 {
	color: var(--navy);
	font-size: 12px;
	margin-bottom: 5px;
}

.info-box p {
	color: #4b5563;
	font-size: 11px;
	line-height: 1.7;
}

/* FOOTER */
.footer {
	margin-top: 38px;
	padding: 20px 0 5px;
	border-top: 1px solid var(--border);
	color: var(--muted);
	font-size: 11px;
	text-align: center;
}

/* RESPONSIVE */
@media ( max-width : 1050px) {
	.cards-grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
}

@media ( max-width : 750px) {
	.layout {
		flex-direction: column;
	}
	.sidebar {
		width: 100%;
		padding: 13px;
	}
	.sidebar-heading, .sidebar-note {
		display: none;
	}
	.sidebar-link {
		display: inline-flex;
		margin: 3px;
		padding: 10px 12px;
	}
	.main-content {
		padding: 25px 20px;
	}
	.nav-container {
		padding: 0 18px;
	}
}

@media ( max-width : 520px) {
	.brand {
		font-size: 19px;
	}
	.admin-label {
		display: none;
	}
	.admin-avatar {
		display: none;
	}
	.profile-area {
		gap: 8px;
	}
	.welcome-banner {
		padding: 22px;
	}
	.banner-icon {
		font-size: 30px;
	}
	.cards-grid {
		grid-template-columns: 1fr;
	}
	.main-content {
		padding: 23px 15px;
	}
	.page-heading h1 {
		font-size: 24px;
	}
}
</style>

</head>

<body>

	<!-- TOP NAVBAR -->

	<header class="navbar">

		<div class="nav-container">

			<a href="${pageContext.request.contextPath}/admin/dashboard"
				class="brand"> <span class="brand-icon">&#9733;</span> FixNear <span
				class="admin-label">ADMIN PANEL</span>

			</a>

			<div class="profile-area">

				<div class="admin-avatar">&#128100;</div>

				<div>

					<div class="welcome-text">Welcome back,</div>

					<div class="admin-name">
						<c:out value="${sessionScope.fullName}" />
					</div>

				</div>

				<a href="${pageContext.request.contextPath}/logout"
					class="logout-btn"> Logout </a>

			</div>

		</div>

	</header>

	<!-- PAGE LAYOUT -->

	<div class="layout">

		<!-- SIDEBAR -->

		<aside class="sidebar">

			<div class="sidebar-heading">MAIN MENU</div>

			<a href="${pageContext.request.contextPath}/admin/dashboard"
				class="sidebar-link active"> <span class="sidebar-icon">&#9633;</span>
				Dashboard

			</a> <a href="${pageContext.request.contextPath}/admin/providers/pending"
				class="sidebar-link"> <span class="sidebar-icon">&#128100;</span>
				Provider Verification

			</a>

			<div class="sidebar-heading" style="margin-top: 30px;">ACCOUNT
			</div>

			<a href="${pageContext.request.contextPath}/logout"
				class="sidebar-link"> <span class="sidebar-icon">&#10162;</span>
				Logout

			</a>

			<div class="sidebar-note">

				<strong>FixNear Administration</strong> Manage the platform and
				review service provider registrations from this dashboard.

			</div>

		</aside>

		<!-- MAIN CONTENT -->

		<main class="main-content">

			<!-- PAGE HEADING -->

			<section class="page-heading">

				<div class="eyebrow">ADMINISTRATION</div>

				<h1>Admin Dashboard</h1>

				<p>Manage FixNear platform activities and service provider
					verification.</p>

			</section>

			<!-- WELCOME BANNER -->

			<section class="welcome-banner">

				<div class="banner-content">

					<h2>
						Hello,
						<c:out value="${sessionScope.fullName}" />
						!
					</h2>

					<p>Welcome to your administration panel. Manage your platform
						activities from one place.</p>

				</div>

				<div class="banner-icon">&#9881;</div>

			</section>

			<!-- MANAGEMENT SECTION -->

			<section>

				<div class="section-header">

					<h2>Platform Management</h2>

					<span class="section-label">ADMIN TOOLS</span>

				</div>

				<div class="cards-grid">

					<!-- PROVIDER VERIFICATION -->

					<article class="feature-card">

						<div class="card-icon icon-purple">&#128100;</div>

						<h3>Provider Verification</h3>

						<p>Review registered service providers and approve or reject
							their verification requests.</p>

						<a
							href="${pageContext.request.contextPath}/admin/providers/pending"
							class="card-action"> Manage Providers &#8594; </a>

					</article>

					<!-- CUSTOMER MANAGEMENT -->

					<article class="feature-card">

						<div class="card-icon icon-green">&#128101;</div>

						<h3>Customer Management</h3>

						<p>Customer account management and customer administration
							features will be available in a future update.</p>

						<button type="button" class="card-action disabled-action" disabled>

							Coming Soon</button>

					</article>

					<!-- BOOKING MANAGEMENT -->

					<article class="feature-card">

						<div class="card-icon icon-orange">&#128197;</div>

						<h3>Booking Management</h3>

						<p>View and monitor customer service bookings from a
							centralized administration panel.</p>

						<button type="button" class="card-action disabled-action" disabled>

							Coming Soon</button>

					</article>

				</div>

			</section>

			<!-- INFORMATION -->

			<section class="info-box">

				<div class="info-icon">&#9432;</div>

				<div>

					<h4>Administrator Information</h4>

					<p>Provider verification is currently available. Customer
						management and booking management are planned for future
						development.</p>

				</div>

			</section>

			<!-- FOOTER -->

			<footer class="footer"> &copy; 2026 FixNear. All rights
				reserved. </footer>

		</main>

	</div>

</body>
</html>