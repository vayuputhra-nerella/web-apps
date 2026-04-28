<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard - StayEase</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', sans-serif;
}

body {
	min-height: 100vh;
	background: #050b18;
	background-image: radial-gradient(circle at top right, rgba(37, 99, 235, 0.18),
		transparent 30%),
		radial-gradient(circle at bottom left, rgba(59, 130, 246, 0.10),
		transparent 35%);
	padding: 40px 15px;
	color: #ffffff;
}

.dashboard-header {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	padding: 35px;
	margin-bottom: 32px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	backdrop-filter: blur(12px);
}

.badge-top {
	display: inline-block;
	padding: 8px 18px;
	border-radius: 50px;
	background: rgba(59, 130, 246, 0.12);
	border: 1px solid rgba(96, 165, 250, 0.20);
	color: #93c5fd;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 15px;
}

.page-title {
	font-size: 32px;
	font-weight: 700;
	margin-bottom: 10px;
	color: #ffffff;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin: 0;
	line-height: 1.7;
}

.admin-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	padding: 30px;
	height: 100%;
	transition: 0.3s;
}

.admin-card:hover {
	transform: translateY(-4px);
}

.icon-box {
	width: 65px;
	height: 65px;
	border-radius: 18px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 28px;
	margin-bottom: 20px;
	background: rgba(59, 130, 246, 0.10);
	border: 1px solid rgba(96, 165, 250, 0.12);
	color: #60a5fa;
}

.logout-icon {
	background: rgba(239, 68, 68, 0.10);
	border: 1px solid rgba(239, 68, 68, 0.12);
	color: #f87171;
}

.card-title {
	font-size: 22px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 12px;
}

.card-text {
	font-size: 14px;
	color: #94a3b8;
	line-height: 1.7;
	margin-bottom: 24px;
}

.btn {
	height: 52px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	width: 100%;
	border: none;
}

.btn-primary {
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.18);
}

.btn-danger {
	background: linear-gradient(135deg, #dc2626, #ef4444);
	box-shadow: 0 12px 30px rgba(239, 68, 68, 0.18);
}

.stats-row {
	margin-bottom: 30px;
}

.stat-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 20px;
	padding: 24px;
	text-align: center;
	box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
}

.stat-number {
	font-size: 28px;
	font-weight: 700;
	color: #ffffff;
}

.stat-label {
	font-size: 13px;
	color: #94a3b8;
	margin-top: 8px;
}

@media ( max-width : 768px) {
	.dashboard-header {
		padding: 28px 22px;
	}
	.admin-card {
		padding: 24px;
	}
	.page-title {
		font-size: 26px;
	}
}
</style>
</head>
<body>

	<div class="container">

		<!-- Header -->
		<div class="dashboard-header">

			<div class="badge-top">Admin Control Center</div>

			<h2 class="page-title">Admin Dashboard</h2>

			<p class="page-subtitle">Manage hotels, bookings, reviews,
				cancellations, and complete hotel operations from one powerful
				professional dashboard.</p>

		</div>

		<!-- Stats Row -->
		<div class="row g-4 stats-row">

			<div class="col-md-4">
				<div class="stat-card">
					<div class="stat-number">500+</div>
					<div class="stat-label">Hotels Managed</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card">
					<div class="stat-number">10K+</div>
					<div class="stat-label">Total Bookings</div>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card">
					<div class="stat-number">24/7</div>
					<div class="stat-label">Admin Monitoring</div>
				</div>
			</div>

		</div>

		<!-- Dashboard Cards -->
		<div class="row g-4">

			<!-- Manage Hotels -->
			<div class="col-md-6 col-lg-4">
				<div class="card admin-card">

					<div class="icon-box">
						<i class="bi bi-building"></i>
					</div>

					<h4 class="card-title">Manage Hotels</h4>

					<p class="card-text">Add, update, delete hotels and manage
						rooms inside each specific hotel with full control.</p>

					<form action="manageHotels" method="get">
						<button type="submit" class="btn btn-primary">Open Panel
						</button>
					</form>

				</div>
			</div>

			<!-- All Bookings -->
			<div class="col-md-6 col-lg-4">
				<div class="card admin-card">

					<div class="icon-box">
						<i class="bi bi-calendar-check"></i>
					</div>

					<h4 class="card-title">All Bookings</h4>

					<p class="card-text">View all user bookings, booking status,
						cancellation handling and reservation management.</p>

					<form action="adminBookings" method="get">
						<button type="submit" class="btn btn-primary">Open Panel
						</button>
					</form>

				</div>
			</div>

			<!-- Reviews -->
			<div class="col-md-6 col-lg-4">
				<div class="card admin-card">

					<div class="icon-box">
						<i class="bi bi-star"></i>
					</div>

					<h4 class="card-title">Reviews</h4>

					<p class="card-text">Monitor customer feedback and improve
						hotel services based on real guest reviews.</p>

					<form action="adminReviews" method="get">
						<button type="submit" class="btn btn-primary">Open Panel
						</button>
					</form>

				</div>
			</div>

			<!-- Logout -->
			<div class="col-md-6 col-lg-4">
				<div class="card admin-card">

					<div class="icon-box logout-icon">
						<i class="bi bi-box-arrow-right"></i>
					</div>

					<h4 class="card-title">Logout</h4>

					<p class="card-text">Securely logout from admin session and
						protect system access and admin security.</p>

					<form action="login.jsp" method="get">
						<button type="submit" class="btn btn-danger">Logout</button>
					</form>

				</div>
			</div>

		</div>

	</div>

</body>
</html>