<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - Add Hotel</title>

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
	background-image: radial-gradient(circle at top right, rgba(37, 99, 235, 0.20),
		transparent 30%),
		radial-gradient(circle at bottom left, rgba(59, 130, 246, 0.12),
		transparent 35%);
	padding: 40px 15px;
	color: #fff;
}

.form-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.45);
	backdrop-filter: blur(14px);
	padding: 45px;
}

.top-badge {
	display: inline-block;
	padding: 8px 18px;
	border-radius: 50px;
	background: rgba(59, 130, 246, 0.12);
	border: 1px solid rgba(96, 165, 250, 0.2);
	color: #93c5fd;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 18px;
}

.page-title {
	font-size: 32px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 8px;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin-bottom: 35px;
}

.form-label {
	font-size: 14px;
	font-weight: 600;
	color: #e2e8f0;
	margin-bottom: 8px;
}

.form-control, textarea {
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 14px;
	color: #ffffff;
	padding: 14px 16px;
	font-size: 14px;
}

.form-control {
	height: 54px;
}

textarea {
	min-height: 130px;
	resize: none;
}

.form-control:focus, textarea:focus {
	background: rgba(255, 255, 255, 0.06);
	color: #ffffff;
	border-color: #3b82f6;
	box-shadow: 0 0 0 0.15rem rgba(59, 130, 246, 0.12);
}

.form-control::placeholder, textarea::placeholder {
	color: #94a3b8;
}

input[type="file"] {
	padding-top: 12px;
}

.btn-add {
	height: 56px;
	border: none;
	border-radius: 14px;
	font-size: 15px;
	font-weight: 600;
	background: linear-gradient(135deg, #16a34a, #22c55e);
	box-shadow: 0 12px 30px rgba(34, 197, 94, 0.18);
	transition: 0.3s;
}

.btn-add:hover {
	transform: translateY(-2px);
}

.btn-back {
	height: 50px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	border: 1px solid rgba(255, 255, 255, 0.08);
	background: rgba(255, 255, 255, 0.04);
	color: #ffffff;
	padding: 0 24px;
	transition: 0.3s;
}

.btn-back:hover {
	background: rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

.section-icon {
	color: #60a5fa;
	margin-right: 8px;
}

@media ( max-width : 768px) {
	.form-card {
		padding: 30px 22px;
	}
	.page-title {
		font-size: 25px;
	}
}
</style>
</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-8">

				<div class="form-card">

					<div class="text-center">
						<div class="top-badge">Admin Hotel Management Panel</div>

						<h2 class="page-title">Add New Hotel</h2>

						<p class="page-subtitle">Create premium hotel listings for
							your StayEase platform</p>
					</div>

					<form action="addHotel" method="post" enctype="multipart/form-data">

						<!-- Hotel Name -->
						<div class="mb-3">
							<label class="form-label"> <i
								class="bi bi-building section-icon"></i> Hotel Name
							</label> <input type="text" name="hotelName" class="form-control"
								placeholder="Enter hotel name" required>
						</div>

						<!-- Location -->
						<div class="mb-3">
							<label class="form-label"> <i
								class="bi bi-geo-alt section-icon"></i> Location
							</label> <input type="text" name="location" class="form-control"
								placeholder="Enter hotel location" required>
						</div>

						<!-- Address -->
						<div class="mb-3">
							<label class="form-label"> <i
								class="bi bi-pin-map section-icon"></i> Address
							</label> <input type="text" name="address" class="form-control"
								placeholder="Enter full address" required>
						</div>

						<!-- Rating -->
						<div class="mb-3">
							<label class="form-label"> <i
								class="bi bi-star section-icon"></i> Rating
							</label> <input type="number" step="0.1" name="rating"
								class="form-control" placeholder="Enter hotel rating" required>
						</div>

						<!-- Price -->
						<div class="mb-3">
							<label class="form-label"> <i
								class="bi bi-cash-stack section-icon"></i> Price Per Night
							</label> <input type="number" step="0.01" name="pricePerNight"
								class="form-control" placeholder="Enter room price" required>
						</div>

						<!-- Description -->
						<div class="mb-3">
							<label class="form-label"> <i
								class="bi bi-card-text section-icon"></i> Description
							</label>

							<textarea name="description" class="form-control"
								placeholder="Enter hotel description" required></textarea>
						</div>

						<!-- Hotel Image -->
						<div class="mb-4">
							<label class="form-label"> <i
								class="bi bi-image section-icon"></i> Hotel Image
							</label> <input type="file" name="hotelImage" class="form-control"
								accept="image/*" required>
						</div>

						<!-- Submit Button -->
						<button type="submit" class="btn btn-success btn-add w-100">
							Add Hotel</button>

					</form>

					<!-- Back Button -->
					<div class="text-center mt-4">
						<form action="manageHotels" method="get">
							<button type="submit" class="btn btn-back">Back to
								Manage Hotels</button>
						</form>
					</div>

				</div>

			</div>
		</div>
	</div>

</body>
</html>