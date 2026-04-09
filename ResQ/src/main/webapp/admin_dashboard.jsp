<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Admin Dashboard</title>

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
	background: linear-gradient(rgba(0, 0, 0, 0.8), rgba(0, 0, 0, 0.9)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	color: white;
}

/* NAVBAR */
.navbar {
	background: rgba(0, 0, 0, 0.9) !important;
	backdrop-filter: blur(12px);
}

/* WRAPPER */
.wrapper {
	padding: 40px 15px;
}

/* CARD */
.card-ui {
	background: rgba(255, 255, 255, 0.07);
	backdrop-filter: blur(14px);
	border-radius: 20px;
	padding: 30px;
	text-align: center;
	transition: 0.3s;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.5);
}

.card-ui:hover {
	transform: translateY(-6px);
	box-shadow: 0 14px 40px rgba(0, 0, 0, 0.6);
}

/* ICON */
.icon {
	font-size: 40px;
	margin-bottom: 10px;
}

/* BUTTON */
.btn {
	border-radius: 25px;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar navbar-dark shadow-sm">
		<div class="container">
			<span class="navbar-brand fw-bold">ResQ Admin Panel</span> <a
				href="<%=request.getContextPath()%>/login.jsp"
				class="btn btn-light btn-sm"> <i class="bi bi-box-arrow-right"></i>
				Logout
			</a>
		</div>
	</nav>

	<!-- MAIN -->
	<div class="container wrapper">

		<h3 class="text-center mb-4 fw-semibold">Admin Dashboard</h3>

		<div class="row g-4 justify-content-center">

			<!-- MANAGE USERS -->
			<div class="col-md-5">
				<div class="card-ui">

					<div class="icon text-primary">
						<i class="bi bi-people-fill"></i>
					</div>

					<h5>Manage Users</h5>
					<p style="color: #ccc;">View and manage all registered users</p>

					<form action="<%=request.getContextPath()%>/ViewUsersController"
						method="get">
						<button class="btn btn-primary w-100 mt-2">View Users</button>
					</form>

				</div>
			</div>

			<!-- MANAGE ACCIDENTS -->
			<div class="col-md-5">
				<div class="card-ui">

					<div class="icon text-danger">
						<i class="bi bi-exclamation-triangle-fill"></i>
					</div>

					<h5>Manage Accidents</h5>
					<p style="color: #ccc;">Monitor and control accident reports</p>

					<form
						action="<%=request.getContextPath()%>/ViewAllAccidentsController"
						method="get">
						<button class="btn btn-danger w-100 mt-2">View Reports</button>
					</form>

				</div>
			</div>

		</div>

	</div>

</body>
</html>