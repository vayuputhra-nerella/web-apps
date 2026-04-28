<%@ page import="java.util.List"%>
<%@ page import="com.model.Hotel"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - Manage Hotels</title>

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

.page-header {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	padding: 35px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.40);
	margin-bottom: 30px;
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
	font-size: 32px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 10px;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
}

.btn-add {
	height: 52px;
	border: none;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 24px;
	background: linear-gradient(135deg, #16a34a, #22c55e);
	box-shadow: 0 12px 30px rgba(34, 197, 94, 0.18);
	color: #ffffff;
}

.hotel-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	margin-bottom: 25px;
	backdrop-filter: blur(12px);
}

.card-body {
	padding: 30px;
}

.hotel-image {
	width: 240px;
	height: 170px;
	object-fit: cover;
	border-radius: 16px;
	margin-bottom: 18px;
	border: 1px solid rgba(255, 255, 255, 0.08);
}

.hotel-title {
	font-size: 24px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 12px;
}

.hotel-info {
	font-size: 14px;
	color: #cbd5e1;
	margin-bottom: 10px;
	line-height: 1.7;
}

.hotel-info i {
	color: #60a5fa;
	margin-right: 8px;
}

.price-box {
	display: inline-block;
	padding: 14px 20px;
	border-radius: 14px;
	background: rgba(59, 130, 246, 0.10);
	border: 1px solid rgba(59, 130, 246, 0.15);
	font-size: 22px;
	font-weight: 700;
	color: #60a5fa;
	margin-bottom: 20px;
}

.action-form {
	margin-bottom: 12px;
}

.btn-action {
	width: 190px;
	height: 48px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	border: none;
}

.btn-edit {
	background: linear-gradient(135deg, #2563eb, #3b82f6);
}

.btn-delete {
	background: linear-gradient(135deg, #dc2626, #ef4444);
}

.btn-room {
	background: linear-gradient(135deg, #111827, #1f2937);
}

.empty-box {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	padding: 35px;
	text-align: center;
	color: #94a3b8;
	font-size: 15px;
}

.btn-back {
	height: 52px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 28px;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

.btn-back:hover {
	background: rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

@media ( max-width : 768px) {
	.page-title {
		font-size: 26px;
	}
	.card-body {
		padding: 24px;
	}
	.d-flex.justify-content-between {
		flex-direction: column;
		gap: 20px;
	}
	.btn-action {
		width: 100%;
	}
}
</style>

</head>
<body>

	<div class="container">

		<!-- Header -->
		<div class="page-header">

			<div
				class="d-flex justify-content-between align-items-center flex-wrap gap-3">

				<div>
					<div class="top-badge">Admin Hotel Management Panel</div>

					<h2 class="page-title">Manage Hotels</h2>

					<p class="page-subtitle">Add, edit, delete hotels and manage
						room operations from one place</p>
				</div>

				<form action="addHotel" method="get">
					<button type="submit" class="btn btn-add">
						<i class="bi bi-plus-circle"></i> Add New Hotel
					</button>
				</form>

			</div>

		</div>

		<%
		List<Hotel> hotelList = (List<Hotel>) request.getAttribute("hotelList");
		%>

		<%
		if (hotelList != null && !hotelList.isEmpty()) {
		%>

		<%
		for (Hotel hotel : hotelList) {
		%>

		<div class="card hotel-card">
			<div class="card-body">

				<div
					class="d-flex justify-content-between align-items-start flex-wrap gap-4">

					<!-- Left Side -->
					<div>

						<%
						if (hotel.getHotelImage() != null && !hotel.getHotelImage().isEmpty()) {
						%>

						<img src="hotel-images/<%=hotel.getHotelImage()%>"
							alt="Hotel Image" class="hotel-image">

						<%
						}
						%>

						<h4 class="hotel-title">
							<%=hotel.getHotelName()%>
						</h4>

						<p class="hotel-info">
							<i class="bi bi-geo-alt-fill"></i>
							<%=hotel.getLocation()%>
						</p>

						<p class="hotel-info">
							<strong>Address:</strong>
							<%=hotel.getAddress()%>
						</p>

						<p class="hotel-info">
							<strong>Rating:</strong> ⭐
							<%=hotel.getRating()%>
						</p>

						<p class="hotel-info">
							<strong>Description:</strong>
							<%=hotel.getDescription()%>
						</p>

					</div>

					<!-- Right Side -->
					<div class="text-md-end">

						<div class="price-box">
							₹
							<%=hotel.getPricePerNight()%>
							/ night
						</div>

						<!-- Edit Hotel -->
						<form action="editHotel" method="get" class="action-form">

							<input type="hidden" name="hotelId"
								value="<%=hotel.getHotelId()%>">

							<button type="submit" class="btn btn-action btn-edit">
								Edit Hotel</button>
						</form>

						<!-- Delete Hotel -->
						<form action="deleteHotel" method="get" class="action-form"
							onsubmit="return confirm('Are you sure you want to delete this hotel?');">

							<input type="hidden" name="hotelId"
								value="<%=hotel.getHotelId()%>">

							<button type="submit" class="btn btn-action btn-delete">
								Delete Hotel</button>
						</form>

						<!-- Manage Rooms -->
						<form action="manageRooms" method="get" class="action-form">

							<input type="hidden" name="hotelId"
								value="<%=hotel.getHotelId()%>">

							<button type="submit" class="btn btn-action btn-room">
								Manage Rooms</button>
						</form>

					</div>

				</div>

			</div>
		</div>

		<%
		}
		%>

		<%
		} else {
		%>

		<div class="empty-box">
			<i class="bi bi-building fs-1"></i> <br> <br> No hotels
			found.
		</div>

		<%
		}
		%>

		<div class="text-center mt-4">

			<form action="admin-dashboard.jsp" method="get">
				<button type="submit" class="btn btn-back">
					<i class="bi bi-arrow-left"></i> Back to Dashboard
				</button>
			</form>

		</div>

	</div>

</body>
</html>