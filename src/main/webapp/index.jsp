
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FixNear - Local Services Made Easy</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet" href="assets/css/style.css">
<link rel="stylesheet" href="assets/css/modern.css">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">

		<div class="container">

			<a class="navbar-brand fw-bold" href="index.jsp"> FixNear<span
				class="text-primary">.</span>
			</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarMenu">

				<span class="navbar-toggler-icon"></span>

			</button>

			<div class="collapse navbar-collapse" id="navbarMenu">

				<ul class="navbar-nav mx-auto">

					<li class="nav-item"><a class="nav-link" href="#home">Home</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="#services">Services</a>
					</li>

					<li class="nav-item"><a class="nav-link" href="#how-it-works">How
							It Works</a></li>

					<li class="nav-item"><a class="nav-link" href="#about">About
							Us</a></li>

				</ul>

				<div class="d-flex gap-2">

					<a href="login.jsp" class="btn btn-outline-primary"> Login </a> <a
						href="customer-register.jsp" class="btn btn-primary"> Register
					</a>

				</div>

			</div>

		</div>

	</nav>


	<!-- Hero Section -->
	<section class="hero-section" id="home">

		<div class="container">

			<div class="row align-items-center">

				<div class="col-lg-7">

					<h1>
						Find Trusted Local <span>Professionals</span> Near You.
					</h1>

					<p class="hero-description">From plumbing to electrical
						repairs, discover skilled professionals and get your problems
						fixed easily.</p>

					<div class="search-box">

						<input type="text" id="serviceSearch"
							placeholder="What service do you need?">

						<button onclick="searchService()">Search</button>

					</div>

					<p class="popular-searches">Popular: Electrician | Plumber | AC
						Repair | Carpenter</p>

				</div>

				<div class="col-lg-5 text-center">

					<div class="hero-card">

						<h2>Fix Your Problems</h2>

						<p>Connect with local experts in just a few clicks.</p>

						<div class="hero-icon">
							<i class="bi bi-tools"></i>
						</div>

					</div>

				</div>

			</div>

		</div>

	</section>


	<!-- Services Section -->
	<section class="services-section" id="services">

		<div class="container">

			<div class="section-heading">

				<h2>Our Popular Services</h2>

				<p>Professional solutions for your everyday problems.</p>

			</div>

			<div class="row g-4">

				<div class="col-md-4 col-lg-3">

					<div class="service-card">

						<div class="service-icon">
							<i class="bi bi-lightning-charge-fill"></i>
						</div>

						<h5>Electrician</h5>

						<p>Electrical repairs and installations.</p>

					</div>

				</div>


				<div class="col-md-4 col-lg-3">

					<div class="service-card">

						<div class="service-icon">
							<i class="bi bi-droplet-fill"></i>
						</div>

						<h5>Plumber</h5>

						<p>Pipe leakage and water repairs.</p>

					</div>

				</div>


				<div class="col-md-4 col-lg-3">

					<div class="service-card">

						<div class="service-icon">
							<i class="bi bi-snow"></i>
						</div>

						<h5>AC Repair</h5>

						<p>AC servicing and maintenance.</p>

					</div>

				</div>


				<div class="col-md-4 col-lg-3">

					<div class="service-card">

						<div class="service-icon">
							<i class="bi bi-hammer"></i>
						</div>

						<h5>Carpenter</h5>

						<p>Furniture repair and installation.</p>

					</div>

				</div>

			</div>


			<!-- View All Services Button -->
			<div class="text-center mt-4">

				<a href="${pageContext.request.contextPath}/services"
					class="btn btn-primary btn-lg"> View All Services <i
					class="bi bi-arrow-right"></i>

				</a>

			</div>

		</div>

	</section>


	<!-- How It Works -->
	<section class="how-section" id="how-it-works">

		<div class="container">

			<div class="section-heading">

				<h2>How FixNear Works</h2>

				<p>Get your problems solved in three simple steps.</p>

			</div>

			<div class="row text-center g-4">

				<div class="col-md-4">

					<div class="work-card">

						<h1>01</h1>

						<h5>Choose a Service</h5>

						<p>Select the service you need.</p>

					</div>

				</div>


				<div class="col-md-4">

					<div class="work-card">

						<h1>02</h1>

						<h5>Find Professionals</h5>

						<p>Explore available local professionals.</p>

					</div>

				</div>


				<div class="col-md-4">

					<div class="work-card">

						<h1>03</h1>

						<h5>Book Your Service</h5>

						<p>Book a professional and get your work done.</p>

					</div>

				</div>

			</div>

		</div>

	</section>


	<!-- About Section -->
	<section class="about-section" id="about">

		<div class="container text-center">

			<h2>Why Choose FixNear?</h2>

			<p>We make finding reliable local service professionals simple,
				convenient, and transparent.</p>

			<div class="row g-4 mt-3">

				<div class="col-md-4">

					<div class="feature-card">

						<i class="bi bi-patch-check-fill"></i>

						<h4>Verified Professionals</h4>

						<p>Find professionals verified by our platform.</p>

					</div>

				</div>


				<div class="col-md-4">

					<div class="feature-card">

						<i class="bi bi-calendar-check-fill"></i>

						<h4>Easy Booking</h4>

						<p>Book services without unnecessary complications.</p>

					</div>

				</div>


				<div class="col-md-4">

					<div class="feature-card">

						<i class="bi bi-star-fill"></i>

						<h4>Transparent Reviews</h4>

						<p>Make informed decisions using customer feedback.</p>

					</div>

				</div>

			</div>

		</div>

	</section>


	<!-- Footer -->
	<footer class="footer">

		<div class="container text-center">

			<h3>FixNear.</h3>

			<p>Find Local Experts. Book Services. Fix Problems.</p>

			<p>© 2026 FixNear. All Rights Reserved.</p>

		</div>

	</footer>


	<!-- Bootstrap JavaScript -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
		
	</script>

	<!-- Custom JavaScript -->
	<script src="assets/js/script.js"></script>

</body>
</html>