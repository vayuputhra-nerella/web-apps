<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - Add Room</title>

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

.page-header {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	padding: 35px;
	margin-bottom: 30px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	backdrop-filter: blur(12px);
}

.badge-top {
	display: inline-block;
	padding: 8px 18px;
	border-radius: 50px;
	background: rgba(59, 130, 246, 0.12);
	border: 1px solid rgba(96, 165, 250, 0.2);
	color: #93c5fd;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 15px;
}

.page-title {
	font-size: 30px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 8px;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin: 0;
}

.form-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.45);
	backdrop-filter: blur(14px);
	padding: 40px;
}

.section-title {
	font-size: 18px;
	font-weight: 600;
	margin-bottom: 22px;
	color: #60a5fa;
	display: flex;
	align-items: center;
	gap: 10px;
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

input[type="file"] {
	padding-top: 12px;
}

.btn {
	height: 52px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 24px;
	border: none;
	transition: 0.3s;
}

.btn-back {
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

.btn-back:hover {
	background: rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

.btn-add {
	background: linear-gradient(135deg, #16a34a, #22c55e);
	box-shadow: 0 12px 30px rgba(34, 197, 94, 0.18);
	color: #ffffff;
}

.btn-add:hover {
	transform: translateY(-2px);
	color: #ffffff;
}

@media ( max-width : 768px) {
	.page-header, .form-card {
		padding: 28px 22px;
	}
	.page-title {
		font-size: 24px;
	}
	.d-flex.justify-content-between {
		flex-direction: column;
		gap: 15px;
	}
	.btn {
		width: 100%;
	}
}
</style>

</head>
<body>

	<div class="container">

		<!-- Header -->
		<div class="page-header">
			<div class="badge-top">Admin Room Management Panel</div>

			<h2 class="page-title">Add New Room</h2>

			<p class="page-subtitle">Add room details, pricing, availability,
				and premium room image for the selected hotel</p>
		</div>

		<div class="row justify-content-center">
			<div class="col-lg-9">

				<div class="form-card">

					<form action="addRoom" method="post" enctype="multipart/form-data">

						<!-- Hidden Hotel ID -->
						<input type="hidden" name="hotelId"
							value="<%=request.getParameter("hotelId")%>">

						<!-- Room Information -->
						<div class="section-title">
							<i class="bi bi-door-open"></i> Room Information
						</div>

						<div class="row">

							<div class="col-md-6 mb-3">
								<label class="form-label"> Room Type </label> <select
									name="roomType" class="form-select" required>

									<option value="">Select Room Type</option>
									<option value="Standard Room">Standard Room</option>
									<option value="Deluxe Room">Deluxe Room</option>
									<option value="Suite Room">Suite Room</option>
									<option value="Family Room">Family Room</option>
									<option value="Executive Room">Executive Room</option>

								</select>
							</div>

							<div class="col-md-6 mb-3">
								<label class="form-label"> Status </label> <select name="status"
									class="form-select" required>

									<option value="">Select Status</option>
									<option value="Available">Available</option>
									<option value="Full">Full</option>
									<option value="Maintenance">Under Maintenance</option>
									<option value="Blocked">Blocked</option>

								</select>
							</div>

						</div>

						<!-- Availability & Pricing -->
						<div class="section-title mt-4">
							<i class="bi bi-bar-chart"></i> Availability & Pricing
						</div>

						<div class="row">

							<div class="col-md-4 mb-3">
								<label class="form-label"> Total Rooms </label> <input
									type="number" name="totalRooms" class="form-control" min="1"
									placeholder="Enter total rooms" required>
							</div>

							<div class="col-md-4 mb-3">
								<label class="form-label"> Available Rooms </label> <input
									type="number" name="availableRooms" class="form-control"
									min="0" placeholder="Enter available rooms" required>
							</div>

							<div class="col-md-4 mb-3">
								<label class="form-label"> Price Per Night (₹) </label> <input
									type="number" name="price" step="0.01" class="form-control"
									min="1" placeholder="Enter room price" required>
							</div>

						</div>

						<!-- Room Image -->
						<div class="section-title mt-4">
							<i class="bi bi-image"></i> Room Image
						</div>

						<div class="mb-4">
							<label class="form-label"> Upload Room Image </label> <input
								type="file" name="roomImage" class="form-control"
								accept="image/*" required>
						</div>

						<!-- Buttons -->
						<div class="d-flex justify-content-between mt-4">

							<form action="manageRooms" method="get">
								<input type="hidden" name="hotelId"
									value="<%=request.getParameter("hotelId")%>">

								<button type="submit" class="btn btn-back">
									<i class="bi bi-arrow-left"></i> Back
								</button>
							</form>

							<button type="submit" class="btn btn-add">
								<i class="bi bi-check-circle"></i> Add Room
							</button>

						</div>

					</form>

				</div>

			</div>
		</div>

	</div>

</body>
</html>