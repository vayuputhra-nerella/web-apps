<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Emergency Response</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background-color: #f8f9fa;
}

/* NAVBAR */
.navbar {
	backdrop-filter: blur(10px);
}

.navbar-brand {
	font-size: 1.5rem;
	letter-spacing: 1px;
}

/* HERO */
.hero {
	min-height: 92vh;
	background: linear-gradient(rgba(0, 0, 0, 0.65), rgba(0, 0, 0, 0.75)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	display: flex;
	align-items: center;
	text-align: center;
	color: white;
}

.hero h1 {
	font-size: 3.5rem;
	font-weight: 700;
}

.hero p {
	font-size: 1.25rem;
	opacity: 0.9;
}

/* BUTTONS */
.btn-custom {
	padding: 12px 28px;
	border-radius: 50px;
	font-weight: 500;
	transition: 0.3s;
}

.btn-custom:hover {
	transform: translateY(-2px);
}

/* FEATURES */
.feature-card {
	border: none;
	border-radius: 20px;
	transition: 0.3s;
	background: white;
}

.feature-card:hover {
	transform: translateY(-10px);
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
}

.icon {
	font-size: 40px;
	color: #dc3545;
}

/* SECTION TITLES */
.section-title {
	font-weight: 700;
}

/* CTA */
.cta {
	background: linear-gradient(135deg, #dc3545, #b02a37);
}

/* FOOTER */
footer {
	background: #212529;
	color: #ccc;
	padding: 20px;
	text-align: center;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<nav
		class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm sticky-top">
		<div class="container">
			<a class="navbar-brand fw-bold" href="#">ResQ</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#nav">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse justify-content-end" id="nav">
				<ul class="navbar-nav align-items-center">
					<li class="nav-item"><a class="nav-link active" href="#">Home</a>
					</li>
					<li class="nav-item"><a class="nav-link" href="login.jsp">Login</a>
					</li>
					<li class="nav-item ms-2"><a
						class="btn btn-danger btn-sm px-3" href="register.jsp">Register</a>
					</li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- HERO -->
	<section class="hero">
		<div class="container">
			<h1>RESQ</h1>
<!-- 			<h4>Emergency Help, Instantly</h4> -->
			<p class="mt-3">Smart accident detection & rapid response system
				that saves lives</p>

			<div class="mt-4">
				<a href="login.jsp" class="btn btn-danger btn-custom me-2"> <i
					class="bi bi-box-arrow-in-right"></i> Login
				</a> <a href="register.jsp" class="btn btn-outline-light btn-custom">
					<i class="bi bi-person-plus"></i> Get Started
				</a>
			</div>
		</div>
	</section>

	<!-- FEATURES -->
	<section class="container py-5">

		<div class="text-center mb-5">
			<h2 class="section-title">Why Choose ResQ?</h2>
			<p class="text-muted">Built for speed, reliability, and
				life-saving response</p>
		</div>

		<div class="row g-4 text-center">

			<div class="col-md-4">
				<div class="card feature-card p-4 h-100 shadow-sm">
					<div class="icon mb-3">
						<i class="bi bi-geo-alt-fill"></i>
					</div>
					<h5 class="fw-semibold">Live Location Tracking</h5>
					<p class="text-muted">Instantly detect and share accident
						location with responders.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card feature-card p-4 h-100 shadow-sm">
					<div class="icon mb-3">
						<i class="bi bi-hospital-fill"></i>
					</div>
					<h5 class="fw-semibold">Hospital Alerts</h5>
					<p class="text-muted">Automatically notify nearest hospitals
						for quick action.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card feature-card p-4 h-100 shadow-sm">
					<div class="icon mb-3">
						<i class="bi bi-people-fill"></i>
					</div>
					<h5 class="fw-semibold">Volunteer Network</h5>
					<p class="text-muted">Nearby volunteers respond immediately to
						emergencies.</p>
				</div>
			</div>

		</div>
	</section>

	<!-- CTA -->
	<section class="cta text-white text-center py-5">
		<div class="container">
			<h2 class="fw-bold">Every Second Matters</h2>
			<p class="mt-2">Join ResQ and be part of a life-saving network</p>

			<a href="register.jsp" class="btn btn-light btn-lg mt-3 px-4">
				Get Started Now </a>
		</div>
	</section>

	<!-- FOOTER -->
	<footer>
		<div class="container">
			<p class="mb-0">© 2026 ResQ Emergency System • Designed for rapid
				response</p>
		</div>
	</footer>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>