<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
// Check whether customer is logged in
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
<link
	href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,700&family=DM+Sans:opsz,wght@9..40,400;9..40,500;9..40,700&display=swap"
	rel="stylesheet">
<style>
:root {
	color-scheme: light dark;
	--page: #eaeff8;
	--card: #ffffff;
	--ink: #10233f;
	--muted: #5b6b85;
	--line: #cfd8e8;
	--blue: #1f4fd8;
	--accent: #1f4fd8;
	--yellow: #ffb81c;
}

@media ( prefers-color-scheme : dark) {
	:root {
		--page: #0a1426;
		--card: #122039;
		--ink: #eef3fc;
		--muted: #a3b2cc;
		--line: #30415f;
		--blue: #3d6cf0;
		--accent: #9db8ff;
	}
}

* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	min-height: 100vh;
	background: var(--page);
	color: var(--ink);
	font-family: "DM Sans", system-ui, sans-serif;
	line-height: 1.5;
}

h1, h2, .brand {
	font-family: "Bricolage Grotesque", system-ui, sans-serif;
}

.wrap {
	width: min(1080px, 100% - 40px);
	margin: 0 auto;
}

header {
	background: var(--card);
	border-bottom: 1px solid var(--line);
}

header .wrap {
	min-height: 70px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 16px;
	flex-wrap: wrap;
	padding: 12px 0;
}

.brand {
	font-size: 1.5rem;
	color: var(--accent);
}

.user {
	display: flex;
	align-items: center;
	gap: 16px;
}

.logout {
	color: var(--ink);
	text-decoration: none;
	font-weight: 700;
	border: 1.5px solid var(--line);
	border-radius: 10px;
	padding: 8px 16px;
}

.logout:hover {
	border-color: var(--blue);
}

.hero {
	position: relative;
	overflow: hidden;
	margin: 32px 0 24px;
	padding: 52px 44px;
	border-radius: 24px;
	color: #fff;
	background: repeating-radial-gradient(circle at 85% 50%, transparent 0 46px, rgba(255
		, 255, 255, .09) 46px 48px), #14307a;
}

.hero h1 {
	font-size: 2.6rem;
	line-height: 1.1;
	margin-bottom: 10px;
	max-width: 16ch;
}

.hero p {
	color: #cbd8ff;
	max-width: 40ch;
}

.pin {
	position: absolute;
	left: 85%;
	top: 50%;
	width: 46px;
	height: 46px;
	background: var(--yellow);
	border-radius: 50% 50% 50% 0;
	transform: translate(-50%, -80%) rotate(-45deg);
}

.pin::after {
	content: "";
	position: absolute;
	inset: 14px;
	background: #14307a;
	border-radius: 50%;
}

/* "Find Services" is the main task, so it gets the widest card */
.grid {
	display: grid;
	grid-template-columns: 1.4fr 1fr 1fr;
	gap: 20px;
	margin-bottom: 40px;
}

.card {
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	background: var(--card);
	border: 1px solid var(--line);
	border-radius: 18px;
	padding: 28px;
}

.card.primary {
	border-top: 5px solid var(--yellow);
}

.card svg {
	width: 32px;
	height: 32px;
	margin-bottom: 18px;
	fill: none;
	stroke: var(--accent);
	stroke-width: 1.8;
	stroke-linecap: round;
	stroke-linejoin: round;
}

.card h2 {
	font-size: 1.35rem;
	margin-bottom: 6px;
}

.card p {
	color: var(--muted);
	margin-bottom: 24px;
}

.btn {
	margin-top: auto;
	font: inherit;
	font-weight: 700;
	text-decoration: none;
	padding: 12px 20px;
	border-radius: 12px;
	cursor: pointer;
	border: 1.5px solid var(--blue);
	background: transparent;
	color: var(--accent);
}

.btn:hover, .primary .btn {
	background: var(--blue);
	color: #fff;
}

.primary .btn:hover {
	filter: brightness(.9);
}

a:focus-visible, button:focus-visible {
	outline: 3px solid var(--yellow);
	outline-offset: 2px;
}

@media ( max-width : 820px) {
	.grid {
		grid-template-columns: 1fr;
	}
	.hero {
		padding: 32px 24px;
	}
	.hero h1 {
		font-size: 2rem;
	}
	.pin {
		display: none;
	}
}
</style>
</head>
<body>

	<header>
		<div class="wrap">
			<div class="brand">FixNear</div>
			<div class="user">
				<span>Welcome, <strong>${sessionScope.fullName}</strong></span> <a
					href="${pageContext.request.contextPath}/logout" class="logout">Log
					out</a>
			</div>
		</div>
	</header>

	<main class="wrap">

		<section class="hero">
			<span class="pin" aria-hidden="true"></span>
			<h1>What needs fixing today?</h1>
			<p>Find trusted professionals for your everyday service needs.</p>
		</section>

		<section class="grid">
			<article class="card primary">
				<svg viewBox="0 0 24 24" aria-hidden="true">
					<circle cx="11" cy="11" r="7" />
					<path d="M20 20l-4-4" /></svg>
				<h2>Find services</h2>
				<p>Search for electricians, plumbers, mechanics and more.</p>
				<a href="${pageContext.request.contextPath}/services" class="btn">
					Explore services </a>
			</article>

			<article class="card">
				<svg viewBox="0 0 24 24" aria-hidden="true">
					<rect x="3" y="5" width="18" height="16" rx="3" />
					<path d="M3 10h18M8 3v4M16 3v4" /></svg>
				<h2>My bookings</h2>
				<p>View and track your service bookings.</p>
				<a href="${pageContext.request.contextPath}/customer/bookings"
					class="btn"> View bookings </a>
			</article>

			<article class="card">
				<svg viewBox="0 0 24 24" aria-hidden="true">
					<circle cx="12" cy="8" r="4" />
					<path d="M4 21c0-4 4-6 8-6s8 2 8 6" /></svg>
				<h2>My profile</h2>
				<p>Manage your personal information.</p>
				<a href="${pageContext.request.contextPath}/profile" class="btn">View
					profile</a>
			</article>
		</section>

	</main>

</body>
</html>
