<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("userId") == null || !"CUSTOMER".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;

}
%>

<!DOCTYPE html>

<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Dashboard | FixNear</title>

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
	--green: #16a34a;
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
	height: 76px;
	background: var(--white);
	border-bottom: 1px solid var(--border);
	display: flex;
	align-items: center;
}

.nav-container {
	width: min(1160px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
}

.brand {
	display: flex;
	align-items: center;
	gap: 11px;
	color: var(--navy);
	font-size: 25px;
	font-weight: 800;
}

.brand-icon {
	width: 42px;
	height: 42px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	background: var(--primary);
	color: white;
	font-size: 22px;
}

.nav-right {
	display: flex;
	align-items: center;
	gap: 20px;
}

.user-info {
	display: flex;
	align-items: center;
	gap: 10px;
	font-size: 13px;
	color: var(--muted);
}

.avatar {
	width: 38px;
	height: 38px;
	border-radius: 50%;
	display: grid;
	place-items: center;
	background: #eef2ff;
	color: var(--primary);
	font-weight: 800;
	font-size: 16px;
}

.user-name {
	color: var(--dark);
	font-weight: 700;
}

.logout-btn {
	padding: 10px 17px;
	border: 1px solid var(--border);
	border-radius: 9px;
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	transition: 0.2s;
}

.logout-btn:hover {
	color: #dc2626;
	border-color: #fecaca;
	background: #fef2f2;
}

/* MAIN CONTAINER */
.container {
	width: min(1160px, 92%);
	margin: 0 auto;
}

/* WELCOME SECTION */
.welcome-section {
	margin-top: 35px;
	margin-bottom: 30px;
}

.welcome-section .eyebrow {
	color: var(--primary);
	font-size: 12px;
	font-weight: 800;
	text-transform: uppercase;
	letter-spacing: 1.2px;
	margin-bottom: 10px;
}

.welcome-section h1 {
	color: var(--dark);
	font-size: 30px;
	letter-spacing: -0.8px;
	margin-bottom: 8px;
}

.welcome-section p {
	color: var(--muted);
	font-size: 14px;
	line-height: 1.7;
}

/* HERO */
.hero {
	position: relative;
	overflow: hidden;
	padding: 43px 45px;
	border-radius: 20px;
	color: white;
	background: linear-gradient(115deg, #172554, #3730a3 65%, #4f46e5);
	margin-bottom: 35px;
	box-shadow: 0 12px 30px rgba(49, 46, 129, 0.15);
}

.hero::before, .hero::after {
	content: "";
	position: absolute;
	border: 1px solid rgba(255, 255, 255, 0.12);
	border-radius: 50%;
	pointer-events: none;
}

.hero::before {
	width: 350px;
	height: 350px;
	right: -100px;
	top: -170px;
}

.hero::after {
	width: 250px;
	height: 250px;
	right: -50px;
	bottom: -170px;
}

.hero-content {
	position: relative;
	z-index: 1;
	max-width: 570px;
}

.hero-badge {
	display: inline-block;
	padding: 7px 12px;
	margin-bottom: 17px;
	border-radius: 30px;
	background: rgba(255, 255, 255, 0.13);
	color: #e0e7ff;
	font-size: 11px;
	font-weight: 700;
	letter-spacing: 0.5px;
}

.hero h2 {
	font-size: 31px;
	line-height: 1.3;
	letter-spacing: -0.7px;
	margin-bottom: 12px;
}

.hero p {
	color: #c7d2fe;
	font-size: 14px;
	line-height: 1.7;
	max-width: 450px;
}

.hero-btn {
	display: inline-flex;
	align-items: center;
	gap: 9px;
	margin-top: 24px;
	padding: 13px 20px;
	border-radius: 9px;
	background: white;
	color: var(--primary-dark);
	font-size: 13px;
	font-weight: 800;
	transition: 0.2s;
}

.hero-btn:hover {
	background: #eef2ff;
	transform: translateY(-2px);
}

/* SECTION HEADING */
.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
	margin-bottom: 18px;
}

.section-heading h2 {
	color: var(--dark);
	font-size: 20px;
}

.section-heading p {
	color: var(--muted);
	font-size: 12px;
	margin-top: 5px;
}

/* DASHBOARD CARDS */
.dashboard-grid {
	display: grid;
	grid-template-columns: 1.2fr 1fr 1fr;
	gap: 20px;
	margin-bottom: 45px;
}

.dashboard-card {
	background: var(--white);
	border: 1px solid var(--border);
	border-radius: 15px;
	padding: 25px;
	display: flex;
	flex-direction: column;
	min-height: 235px;
	box-shadow: var(--shadow);
	transition: 0.25s;
}

.dashboard-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 13px 30px rgba(15, 23, 42, 0.09);
}

.dashboard-card.featured {
	border-top: 4px solid var(--primary);
}

.card-icon {
	width: 48px;
	height: 48px;
	display: grid;
	place-items: center;
	border-radius: 12px;
	background: #eef2ff;
	color: var(--primary);
	font-size: 23px;
	margin-bottom: 20px;
}

.dashboard-card h3 {
	color: var(--dark);
	font-size: 17px;
	margin-bottom: 9px;
}

.dashboard-card p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
	margin-bottom: 22px;
}

.card-link {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	margin-top: auto;
	color: var(--primary);
	font-size: 13px;
	font-weight: 800;
}

.card-link:hover {
	color: var(--primary-dark);
	gap: 12px;
}

/* INFO SECTION */
.info-section {
	padding: 25px;
	background: white;
	border: 1px solid var(--border);
	border-radius: 15px;
	margin-bottom: 40px;
}

.info-section h3 {
	color: var(--dark);
	font-size: 16px;
	margin-bottom: 10px;
}

.info-section p {
	color: var(--muted);
	font-size: 13px;
	line-height: 1.8;
}

/* FOOTER */
.footer {
	border-top: 1px solid var(--border);
	background: white;
	padding: 22px 0;
}

.footer-content {
	width: min(1160px, 92%);
	margin: auto;
	display: flex;
	justify-content: space-between;
	gap: 15px;
	color: var(--muted);
	font-size: 12px;
}

/* RESPONSIVE */
@media ( max-width : 850px) {
	.dashboard-grid {
		grid-template-columns: repeat(2, 1fr);
	}
	.hero {
		padding: 35px 30px;
	}
}

@media ( max-width : 600px) {
	.navbar {
		height: auto;
		padding: 13px 0;
	}
	.nav-container {
		align-items: flex-start;
	}
	.brand {
		font-size: 21px;
	}
	.brand-icon {
		width: 36px;
		height: 36px;
	}
	.nav-right {
		gap: 9px;
	}
	.user-info {
		display: none;
	}
	.logout-btn {
		padding: 9px 12px;
	}
	.welcome-section h1 {
		font-size: 25px;
	}
	.hero {
		padding: 30px 23px;
	}
	.hero h2 {
		font-size: 25px;
	}
	.dashboard-grid {
		grid-template-columns: 1fr;
	}
	.dashboard-card {
		min-height: 210px;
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

			<a href="${pageContext.request.contextPath}/customer-dashboard.jsp"
				class="brand"> <span class="brand-icon">&#9733;</span> FixNear

			</a>

			<div class="nav-right">

				<div class="user-info">

					<div class="avatar">${empty sessionScope.fullName ? 'C' : sessionScope.fullName.substring(0,1)}
					</div>

					<span> Welcome, <strong class="user-name"> <c:out
								value="${sessionScope.fullName}" />
					</strong>
					</span>

				</div>

				<a href="${pageContext.request.contextPath}/logout"
					class="logout-btn"> Logout &#8594; </a>

			</div>

		</div>

	</header>

	<main class="container">

		<!-- WELCOME -->

		<section class="welcome-section">

			<div class="eyebrow">CUSTOMER DASHBOARD</div>

			<h1>
				Welcome back,
				<c:out value="${sessionScope.fullName}" />
				!
			</h1>

			<p>Manage your services, bookings and personal information from
				one convenient place.</p>

		</section>

		<!-- HERO -->

		<section class="hero">

			<div class="hero-content">

				<div class="hero-badge">YOUR LOCAL SERVICE PARTNER</div>

				<h2>What needs fixing today?</h2>

				<p>Find trusted professionals for your everyday home service
					needs. Explore available services and book the right expert.</p>

				<a href="${pageContext.request.contextPath}/services"
					class="hero-btn"> Explore Services &#8594; </a>

			</div>

		</section>

		<!-- DASHBOARD OPTIONS -->

		<section>

			<div class="section-heading">

				<div>
					<h2>Manage Your Account</h2>
					<p>Everything you need, all in one place.</p>
				</div>

			</div>

			<div class="dashboard-grid">

				<!-- FIND SERVICES -->

				<article class="dashboard-card featured">

					<div class="card-icon">&#128269;</div>

					<h3>Find Services</h3>

					<p>Discover electricians, plumbers, mechanics, carpenters and
						other local professionals.</p>

					<a href="${pageContext.request.contextPath}/services"
						class="card-link"> Explore Services &#8594; </a>

				</article>

				<!-- MY BOOKINGS -->

				<article class="dashboard-card">

					<div class="card-icon">&#128197;</div>

					<h3>My Bookings</h3>

					<p>View your bookings and track the progress of your requested
						services.</p>

					<a href="${pageContext.request.contextPath}/customer/bookings"
						class="card-link"> View Bookings &#8594; </a>

				</article>

				<!-- MY PROFILE -->

				<article class="dashboard-card">

					<div class="card-icon">&#128100;</div>

					<h3>My Profile</h3>

					<p>View and update your personal information, contact details
						and address.</p>

					<a href="${pageContext.request.contextPath}/profile"
						class="card-link"> View Profile &#8594; </a>

				</article>

			</div>

		</section>

		<!-- INFORMATION -->

		<section class="info-section">

			<h3>Need help finding a professional?</h3>

			<p>Explore the available service categories, compare
				professionals and choose the service that matches your requirements.
				You can track your booking status anytime from the My Bookings
				section.</p>

		</section>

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