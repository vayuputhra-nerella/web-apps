<%@ page import="com.model.Hotel"%>

<%
Hotel hotel = (Hotel) request.getAttribute("hotel");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - Edit Hotel</title>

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

.form-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.40);
	padding: 40px;
	backdrop-filter: blur(14px);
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
	font-size: 30px;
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

.hotel-image-preview {
	width: 100%;
	max-width: 320px;
	height: 210px;
	object-fit: cover;
	border-radius: 16px;
	border: 1px solid rgba(255, 255, 255, 0.08);
	margin-top: 10px;
}

.image-box {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 18px;
	padding: 20px;
}

.btn {
	height: 52px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 28px;
	border: none;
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

.btn-update {
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.20);
	color: #ffffff;
}

.btn-update:hover {
	transform: translateY(-2px);
	color: #ffffff;
}

.no-image {
	color: #94a3b8;
	font-size: 14px;
}

@media ( max-width : 768px) {
	.form-card {
		padding: 25px;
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
		<div class="row justify-content-center">
			<div class="col-lg-8">

				<div class="form-card">

					<div class="text-center">
						<div class="top-badge">Admin Hotel Management Panel</div>

						<h2 class="page-title">Edit Hotel</h2>

						<p class="page-subtitle">Update hotel details, pricing, image
							and complete property information</p>
					</div>

					<form action="editHotel" method="post"
						enctype="multipart/form-data">

						<!-- Hidden Fields -->
						<input type="hidden" name="hotelId"
							value="<%=hotel.getHotelId()%>"> <input type="hidden"
							name="oldImage" value="<%=hotel.getHotelImage()%>">

						<!-- Hotel Name -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-building"></i>
								Hotel Name
							</label> <input type="text" name="hotelName"
								value="<%=hotel.getHotelName()%>" class="form-control" required>
						</div>

						<!-- Location -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-geo-alt"></i>
								Location
							</label> <input type="text" name="location"
								value="<%=hotel.getLocation()%>" class="form-control" required>
						</div>

						<!-- Address -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-pin-map"></i>
								Address
							</label> <input type="text" name="address"
								value="<%=hotel.getAddress()%>" class="form-control" required>
						</div>

						<!-- Rating -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-star"></i>
								Rating
							</label> <input type="number" step="0.1" name="rating"
								value="<%=hotel.getRating()%>" class="form-control" required>
						</div>

						<!-- Price -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-cash-stack"></i>
								Price Per Night
							</label> <input type="number" step="0.01" name="pricePerNight"
								value="<%=hotel.getPricePerNight()%>" class="form-control"
								required>
						</div>

						<!-- Description -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-card-text"></i>
								Description
							</label>

							<textarea name="description" class="form-control" required><%=hotel.getDescription()%></textarea>
						</div>

						<!-- Current Image -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-image"></i>
								Current Hotel Image
							</label>

							<div class="image-box">

								<%
								if (hotel.getHotelImage() != null && !hotel.getHotelImage().isEmpty()) {
								%>

								<img src="hotel-images/<%=hotel.getHotelImage()%>"
									alt="Hotel Image" class="hotel-image-preview">

								<%
								} else {
								%>

								<p class="no-image">No image available</p>

								<%
								}
								%>

							</div>
						</div>

						<!-- Upload New Image -->
						<div class="mb-4">
							<label class="form-label"> <i class="bi bi-upload"></i>
								Upload New Hotel Image (Optional)
							</label> <input type="file" name="hotelImage" class="form-control"
								accept="image/*">
						</div>

						<!-- Buttons -->
						<div class="d-flex justify-content-between">

							<form action="manageHotels" method="get">
								<button type="submit" class="btn btn-back">
									<i class="bi bi-arrow-left"></i> Back
								</button>
							</form>

							<button type="submit" class="btn btn-update">
								<i class="bi bi-check-circle"></i> Update Hotel
							</button>

						</div>

					</form>

				</div>

			</div>
		</div>
	</div>

</body>
</html>