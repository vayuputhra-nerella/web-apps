<%@ page import="com.model.Room"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - Book Room</title>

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

.booking-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.40);
	overflow: hidden;
	backdrop-filter: blur(14px);
}

.room-img {
	width: 100%;
	height: 320px;
	object-fit: cover;
}

.card-body {
	padding: 35px;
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

.room-title {
	font-size: 30px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 18px;
}

.info-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
	gap: 16px;
	margin-bottom: 24px;
}

.info-box {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 14px;
	padding: 16px;
}

.info-label {
	font-size: 13px;
	color: #94a3b8;
	margin-bottom: 6px;
}

.info-value {
	font-size: 15px;
	font-weight: 600;
	color: #ffffff;
}

.price-box {
	display: inline-block;
	padding: 18px 24px;
	border-radius: 16px;
	background: rgba(34, 197, 94, 0.10);
	border: 1px solid rgba(34, 197, 94, 0.15);
	font-size: 24px;
	font-weight: 700;
	color: #4ade80;
	margin-bottom: 28px;
}

.form-label {
	font-size: 14px;
	font-weight: 600;
	color: #e2e8f0;
	margin-bottom: 8px;
}

.form-control {
	height: 54px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 14px;
	color: #ffffff;
	padding: 12px 16px;
	font-size: 14px;
}

.form-control:focus {
	background: rgba(255, 255, 255, 0.06);
	color: #ffffff;
	border-color: #3b82f6;
	box-shadow: 0 0 0 0.15rem rgba(59, 130, 246, 0.12);
}

.btn-book {
	height: 56px;
	border: none;
	border-radius: 14px;
	font-size: 15px;
	font-weight: 600;
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.20);
}

.btn-book:hover {
	transform: translateY(-2px);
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
	.room-img {
		height: 240px;
	}
	.card-body {
		padding: 24px;
	}
	.room-title {
		font-size: 24px;
	}
}
</style>

</head>
<body>

	<div class="container">

		<%
		Room room = (Room) request.getAttribute("room");
		%>

		<div class="row justify-content-center">
			<div class="col-lg-8">

				<div class="card booking-card">

					<!-- Room Image -->
					<%
					if (room != null && room.getRoomImage() != null && !room.getRoomImage().isEmpty()) {
					%>

					<img src="room-images/<%=room.getRoomImage()%>" class="room-img"
						alt="Room Image">

					<%
					}
					%>

					<div class="card-body">

						<div class="top-badge">Premium Room Booking</div>

						<h3 class="room-title">
							<%=room.getRoomType()%>
						</h3>

						<div class="info-grid">

							<div class="info-box">
								<div class="info-label">Available Rooms</div>

								<div class="info-value">
									<%=room.getAvailableRooms()%>
								</div>
							</div>

							<div class="info-box">
								<div class="info-label">Room Status</div>

								<div class="info-value">
									<%=room.getStatus()%>
								</div>
							</div>

						</div>

						<div class="price-box">
							₹
							<%=room.getPrice()%>
							/ night
						</div>

						<form action="confirmBooking" method="post">

							<!-- Hidden Room ID -->
							<input type="hidden" name="roomId" value="<%=room.getRoomId()%>">

							<!-- Check-In -->
							<div class="mb-3">
								<label class="form-label"> Check-In Date </label> <input
									type="date" name="checkIn" class="form-control" required>
							</div>

							<!-- Check-Out -->
							<div class="mb-3">
								<label class="form-label"> Check-Out Date </label> <input
									type="date" name="checkOut" class="form-control" required>
							</div>

							<!-- Rooms Count -->
							<div class="mb-4">
								<label class="form-label"> Number of Rooms </label> <input
									type="number" name="roomsBooked" class="form-control" min="1"
									max="<%=room.getAvailableRooms()%>" required>
							</div>

							<!-- Confirm Button -->
							<button type="submit" class="btn btn-primary btn-book w-100">
								<i class="bi bi-check-circle"></i> Confirm Booking
							</button>

						</form>

					</div>
				</div>

				<!-- Back Button -->
				<div class="text-center mt-4">

					<form action="user-dashboard.jsp" method="get">
						<button type="submit" class="btn btn-back">
							<i class="bi bi-arrow-left"></i> Back to Dashboard
						</button>
					</form>

				</div>

			</div>
		</div>

	</div>

</body>
</html>