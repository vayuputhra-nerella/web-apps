<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - User Dashboard</title>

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

.header-box {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	padding: 40px;
	margin-bottom: 30px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.40);
	backdrop-filter: blur(14px);
	text-align: center;
}

.top-badge {
	display: inline-block;
	padding: 8px 18px;
	border-radius: 50px;
	background: rgba(59, 130, 246, 0.12);
	border: 1px solid rgba(96, 165, 250, 0.20);
	color: #93c5fd;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 18px;
}

.page-title {
	font-size: 34px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 12px;
}

.page-subtitle {
	font-size: 15px;
	color: #94a3b8;
	max-width: 700px;
	margin: 0 auto;
	line-height: 1.7;
}

.dashboard-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.35);
	backdrop-filter: blur(14px);
}

.search-box {
	padding: 40px;
}

.section-title {
	font-size: 28px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 10px;
}

.section-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin-bottom: 30px;
}

.form-label {
	font-size: 14px;
	font-weight: 600;
	color: #e2e8f0;
	margin-bottom: 8px;
}

.form-control, .form-select {
	height: 54px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 14px;
	color: #ffffff;
	padding: 12px 16px;
	font-size: 14px;
}

.form-control::placeholder {
	color: #94a3b8;
}

.form-control:focus, .form-select:focus {
	background: rgba(255, 255, 255, 0.06);
	color: #ffffff;
	border-color: #3b82f6;
	box-shadow: 0 0 0 0.15rem rgba(59, 130, 246, 0.12);
}

.form-select option {
	background: #0f172a;
	color: #ffffff;
}

.btn-search {
	height: 54px;
	border: none;
	border-radius: 14px;
	font-size: 15px;
	font-weight: 600;
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.20);
	color: #ffffff;
}

.btn-search:hover {
	transform: translateY(-2px);
}

.quick-actions {
	margin-top: 35px;
	padding-top: 30px;
	border-top: 1px solid rgba(255, 255, 255, 0.06);
}

.action-btn {
	height: 50px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 24px;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid rgba(255, 255, 255, 0.08);
	color: #ffffff;
	text-decoration: none;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 8px;
}

.action-btn:hover {
	background: rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

@media ( max-width : 768px) {
	.header-box, .search-box {
		padding: 25px;
	}
	.page-title {
		font-size: 28px;
	}
	.section-title {
		font-size: 22px;
	}
}
</style>

</head>
<body>

	<div class="container">

		<!-- Welcome Section -->
		<div class="header-box">

			<div class="top-badge">Premium Travel Experience</div>

			<h2 class="page-title">Welcome to StayEase</h2>

			<p class="page-subtitle">Search hotels by destination, compare
				prices, check ratings, and book your perfect stay with a smooth
				premium booking experience.</p>

		</div>

		<!-- Search Card -->
		<div class="card dashboard-card">
			<div class="search-box">

				<h4 class="section-title">Search Hotels</h4>

				<p class="section-subtitle">Find the best hotels based on your
					preferred location, rating and budget</p>

				<form action="searchHotels" method="post">

					<div class="row">

						<!-- Destination -->
						<div class="col-md-4 mb-3">
							<label class="form-label"> <i class="bi bi-geo-alt"></i>
								Destination
							</label> <input type="text" name="location" class="form-control"
								placeholder="Example: Hyderabad" required>
						</div>

						<!-- Rating -->
						<div class="col-md-3 mb-3">
							<label class="form-label"> <i class="bi bi-star"></i>
								Minimum Rating
							</label> <select name="rating" class="form-select">

								<option value="">Select Rating</option>
								<option value="5">5 Star</option>
								<option value="4">4 Star & Above</option>
								<option value="3">3 Star & Above</option>

							</select>
						</div>

						<!-- Budget -->
						<div class="col-md-3 mb-3">
							<label class="form-label"> <i class="bi bi-cash-stack"></i>
								Max Budget
							</label> <input type="number" name="price" class="form-control"
								placeholder="Example: 5000">
						</div>

						<!-- Search Button -->
						<div class="col-md-2 d-flex align-items-end mb-3">

							<button type="submit" class="btn btn-primary btn-search w-100">
								Search</button>

						</div>

					</div>

				</form>

				<!-- Quick Actions -->
				<div class="quick-actions">

					<div class="d-flex flex-wrap gap-3">

						<a href="myBookings" class="action-btn"> <i
							class="bi bi-calendar-check"></i> My Bookings
						</a> <a href="login.jsp" class="action-btn"> <i
							class="bi bi-box-arrow-right"></i> Logout
						</a>

					</div>

				</div>

			</div>
		</div>

	</div>

</body>
</html>