<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Public Dashboard</title>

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
	background: linear-gradient(rgba(0, 0, 0, 0.75), rgba(0, 0, 0, 0.9)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	color: white;
}

/* SIDEBAR */
.sidebar {
	height: 100vh;
	background: rgba(0, 0, 0, 0.85);
	backdrop-filter: blur(10px);
	color: white;
	padding-top: 20px;
	position: fixed;
	width: 240px;
}

.sidebar h4 {
	text-align: center;
	margin-bottom: 30px;
}

.sidebar a {
	display: block;
	color: #ccc;
	padding: 12px 20px;
	text-decoration: none;
	transition: 0.3s;
}

.sidebar a:hover {
	background: rgba(255, 255, 255, 0.1);
	color: white;
}

.sidebar .active {
	background: #dc3545;
	color: white;
	border-radius: 8px;
	margin: 5px;
}

/* MAIN */
.main {
	margin-left: 240px;
	padding: 25px;
}

/* TOPBAR */
.topbar {
	background: rgba(255, 255, 255, 0.08);
	backdrop-filter: blur(10px);
	padding: 12px 20px;
	border-radius: 12px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

/* CARDS */
.dashboard-card {
	background: rgba(255, 255, 255, 0.08);
	backdrop-filter: blur(12px);
	border-radius: 18px;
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

	<!-- SIDEBAR -->
	<div class="sidebar">
		<h4>ResQ</h4>

		<a href="#" class="active"> <i class="bi bi-speedometer2"></i>
			Dashboard
		</a> <a href="report_accident.jsp"> <i
			class="bi bi-exclamation-triangle"></i> Report Accident
		</a> <a href="ViewMyReportsController"> <i class="bi bi-file-text"></i>
			My Reports
		</a> <a href="<%=request.getContextPath()%>/login.jsp"> <i class="bi bi-box-arrow-right"></i> Logout
		</a>
	</div>

	<!-- MAIN -->
	<div class="main">

		<!-- TOPBAR -->
		<div class="topbar mb-4">
			<h5 class="mb-0">Public Dashboard</h5>
			<span style="color: #ccc;">Welcome User</span>
		</div>

		<!-- CARDS -->
		<div class="row g-4">

			<!-- REPORT -->
			<div class="col-md-6">
				<div class="dashboard-card text-center">

					<div class="icon text-danger mb-3">
						<i class="bi bi-exclamation-triangle-fill"></i>
					</div>

					<h5>Report Accident</h5>
					<p style="color: #ccc;">Notify emergency services instantly</p>

					<form action="report_accident.jsp" method="get">
						<button class="btn btn-danger w-100">Report Now</button>
					</form>

				</div>
			</div>

			<!-- REPORTS -->
			<div class="col-md-6">
				<div class="dashboard-card text-center">

					<div class="icon text-primary mb-3">
						<i class="bi bi-file-text-fill"></i>
					</div>

					<h5>My Reports</h5>
					<p style="color: #ccc;">Track your submitted cases</p>

					<form action="ViewMyReportsController" method="get">
						<button class="btn btn-primary w-100">View Reports</button>
					</form>

				</div>
			</div>

		</div>

	</div>

</body>
</html>