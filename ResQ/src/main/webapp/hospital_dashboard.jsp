<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Hospital Dashboard</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
body {
	height: 100vh;
	background: linear-gradient(rgba(0, 0, 0, 0.75), rgba(0, 0, 0, 0.9)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	font-family: 'Segoe UI', sans-serif;
	color: white;
}

/* NAVBAR */
.navbar {
	background: rgba(0, 0, 0, 0.85) !important;
	backdrop-filter: blur(10px);
}

/* WRAPPER */
.wrapper {
	padding: 40px 15px;
}

/* CARD */
.dashboard-card {
	background: rgba(255, 255, 255, 0.08);
	backdrop-filter: blur(12px);
	border-radius: 20px;
	padding: 25px;
	color: white;
	transition: 0.3s;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.4);
}

.dashboard-card:hover {
	transform: translateY(-6px);
	box-shadow: 0 12px 35px rgba(0, 0, 0, 0.6);
}

/* ICON */
.icon {
	font-size: 35px;
}

/* BUTTON */
.btn {
	border-radius: 25px;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar navbar-dark">
		<div class="container">
			<span class="navbar-brand fw-bold">ResQ Hospital</span> <a
				href="<%=request.getContextPath()%>/login.jsp" class="btn btn-light btn-sm"> <i
				class="bi bi-box-arrow-right"></i> Logout
			</a>
		</div>
	</nav>

	<!-- MAIN -->
	<div class="container wrapper">

		<h3 class="text-center mb-4">Hospital Dashboard</h3>

		<div class="row justify-content-center">

			<div class="col-md-5">
				<div class="dashboard-card text-center">

					<div class="icon text-danger mb-3">
						<i class="bi bi-hospital-fill"></i>
					</div>

					<h5>View Emergency Alerts</h5>
					<p style="color: #ccc;">Monitor incoming accident cases and
						respond quickly</p>

					<form action="ViewAccidentController" method="get">
						<button class="btn btn-danger w-100">View Emergencies</button>
					</form>

				</div>
			</div>

		</div>

	</div>

</body>
</html>