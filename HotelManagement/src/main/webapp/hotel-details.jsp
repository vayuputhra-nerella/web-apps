<%@ page import="java.util.List"%>
<%@ page import="com.model.Hotel"%>
<%@ page import="com.model.Room"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - Hotel Details</title>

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

.hotel-box {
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

.hotel-title {
	font-size: 32px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 15px;
}

.hotel-meta {
	font-size: 15px;
	color: #cbd5e1;
	margin-bottom: 12px;
}

.hotel-meta i {
	color: #60a5fa;
	margin-right: 8px;
}

.section-title {
	font-size: 28px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 25px;
}

.room-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	margin-bottom: 25px;
	overflow: hidden;
	height: 100%;
}

.room-img {
	height: 240px;
	width: 100%;
	object-fit: cover;
}

.card-body {
	padding: 28px;
}

.room-title {
	font-size: 22px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 18px;
}

.room-info {
	font-size: 14px;
	color: #cbd5e1;
	margin-bottom: 10px;
}

.price-box {
	display: inline-block;
	padding: 14px 20px;
	border-radius: 14px;
	background: rgba(34, 197, 94, 0.10);
	border: 1px solid rgba(34, 197, 94, 0.15);
	font-size: 22px;
	font-weight: 700;
	color: #4ade80;
	margin-top: 10px;
}

.btn-book {
	height: 52px;
	border: none;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.20);
	margin-top: 20px;
}

.btn-book:hover {
	transform: translateY(-2px);
}

.form-label {
	font-size: 14px;
	font-weight: 600;
	color: #e2e8f0;
	margin-bottom: 8px;
}

.form-select, .form-control, textarea {
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 14px;
	color: #ffffff;
	padding: 14px 16px;
	font-size: 14px;
}

.form-select {
	height: 54px;
}

textarea {
	resize: none;
	min-height: 130px;
}

.form-control:focus, .form-select:focus, textarea:focus {
	background: rgba(255, 255, 255, 0.06);
	color: #ffffff;
	border-color: #3b82f6;
	box-shadow: 0 0 0 0.15rem rgba(59, 130, 246, 0.12);
}

.btn-review {
	height: 54px;
	border: none;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	background: linear-gradient(135deg, #16a34a, #22c55e);
	box-shadow: 0 12px 30px rgba(34, 197, 94, 0.18);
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

.empty-box {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	padding: 35px;
	text-align: center;
	color: #94a3b8;
}

@media ( max-width : 768px) {
	.hotel-box {
		padding: 24px;
	}
	.hotel-title {
		font-size: 26px;
	}
	.section-title {
		font-size: 22px;
	}
}
</style>

</head>
<body>

	<div class="container">

		<%
		Hotel hotel = (Hotel) request.getAttribute("hotel");
		List<Room> roomList = (List<Room>) request.getAttribute("roomList");
		%>

		<!-- Hotel Details -->
		<div class="hotel-box">

			<div class="top-badge">Premium Hotel Details</div>

			<h2 class="hotel-title">
				<%=hotel.getHotelName()%>
			</h2>

			<p class="hotel-meta">
				<i class="bi bi-geo-alt-fill"></i>
				<%=hotel.getLocation()%>
			</p>

			<p class="hotel-meta">
				<strong>Address:</strong>
				<%=hotel.getAddress()%>
			</p>

			<p class="hotel-meta">
				<strong>Rating:</strong> ⭐
				<%=hotel.getRating()%>
			</p>

			<p class="hotel-meta">
				<strong>Description:</strong>
				<%=hotel.getDescription()%>
			</p>

		</div>

		<!-- Room Details -->
		<h3 class="section-title">Available Rooms</h3>

		<%
		if (roomList != null && !roomList.isEmpty()) {
		%>

		<div class="row">

			<%
			for (Room room : roomList) {
			%>

			<div class="col-md-6">

				<div class="card room-card">

					<img src="<%=room.getRoomImage()%>" class="room-img"
						alt="Room Image">

					<div class="card-body">

						<h4 class="room-title">
							<%=room.getRoomType()%>
						</h4>

						<p class="room-info">
							<strong>Total Rooms:</strong>
							<%=room.getTotalRooms()%>
						</p>

						<p class="room-info">
							<strong>Available Rooms:</strong>
							<%=room.getAvailableRooms()%>
						</p>

						<p class="room-info">
							<strong>Status:</strong>
							<%=room.getStatus()%>
						</p>

						<div class="price-box">
							₹
							<%=room.getPrice()%>
							/ night
						</div>

						<a href="bookRoom?roomId=<%=room.getRoomId()%>"
							class="btn btn-primary btn-book w-100"> Book Now </a>

					</div>

				</div>

			</div>

			<%
			}
			%>

		</div>

		<%
		} else {
		%>

		<div class="empty-box">
			<i class="bi bi-inbox fs-1"></i> <br> <br> No rooms
			available for this hotel.
		</div>

		<%
		}
		%>

		<!-- Review Section -->
		<div class="hotel-box mt-5">

			<h3 class="section-title">Write a Review</h3>

			<form action="addReview" method="post">

				<input type="hidden" name="hotelId" value="<%=hotel.getHotelId()%>">

				<div class="mb-3">
					<label class="form-label"> Rating </label> <select name="rating"
						class="form-select" required>

						<option value="">Select Rating</option>
						<option value="5">5 - Excellent</option>
						<option value="4">4 - Very Good</option>
						<option value="3">3 - Good</option>
						<option value="2">2 - Average</option>
						<option value="1">1 - Poor</option>

					</select>
				</div>

				<div class="mb-4">
					<label class="form-label"> Comment </label>

					<textarea name="comment" class="form-control"
						placeholder="Share your experience..." required></textarea>
				</div>

				<button type="submit" class="btn btn-success btn-review">
					Submit Review</button>

			</form>

		</div>

		<div class="text-center mt-4">
			<a href="user-dashboard.jsp" class="btn btn-back"> <i
				class="bi bi-arrow-left"></i> Back to Dashboard
			</a>
		</div>

	</div>

</body>
</html>