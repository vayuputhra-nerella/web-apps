<%@ page import="java.util.List"%>
<%@ page import="com.model.Room"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - Manage Rooms</title>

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

.room-card {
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

.room-image {
	width: 240px;
	height: 170px;
	object-fit: cover;
	border-radius: 16px;
	margin-bottom: 18px;
	border: 1px solid rgba(255, 255, 255, 0.08);
}

.room-title {
	font-size: 24px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 12px;
}

.room-info {
	font-size: 14px;
	color: #cbd5e1;
	margin-bottom: 10px;
	line-height: 1.7;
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
					<div class="top-badge">Admin Room Management Panel</div>

					<h2 class="page-title">Manage Rooms</h2>

					<p class="page-subtitle">Add, update and manage room inventory,
						pricing and availability</p>
				</div>

				<!-- Add New Room -->
				<form action="addRoom" method="get">
					<input type="hidden" name="hotelId"
						value="<%=request.getAttribute("hotelId")%>">

					<button type="submit" class="btn btn-add">
						<i class="bi bi-plus-circle"></i> Add New Room
					</button>
				</form>

			</div>

		</div>

		<%
		List<Room> roomList = (List<Room>) request.getAttribute("roomList");
		%>

		<%
		if (roomList != null && !roomList.isEmpty()) {
		%>

		<%
		for (Room room : roomList) {
		%>

		<div class="card room-card">
			<div class="card-body">

				<div
					class="d-flex justify-content-between align-items-start flex-wrap gap-4">

					<!-- Left Side -->
					<div>

						<!-- Room Image -->
						<%
						if (room.getRoomImage() != null && !room.getRoomImage().isEmpty()) {
						%>

						<img src="room-images/<%=room.getRoomImage()%>" class="room-image"
							alt="Room Image">

						<%
						}
						%>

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

					</div>

					<!-- Right Side -->
					<div class="text-md-end">

						<div class="price-box">
							₹
							<%=room.getPrice()%>
							/ night
						</div>

						<!-- Edit Room -->
						<form action="editRoom" method="get" class="action-form">

							<input type="hidden" name="roomId" value="<%=room.getRoomId()%>">

							<input type="hidden" name="hotelId"
								value="<%=room.getHotelId()%>">

							<button type="submit" class="btn btn-action btn-edit">
								Edit Room</button>
						</form>

						<!-- Delete Room -->
						<form action="deleteRoom" method="get" class="action-form"
							onsubmit="return confirm('Are you sure you want to delete this room?');">

							<input type="hidden" name="roomId" value="<%=room.getRoomId()%>">

							<input type="hidden" name="hotelId"
								value="<%=room.getHotelId()%>">

							<button type="submit" class="btn btn-action btn-delete">
								Delete Room</button>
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
			<i class="bi bi-door-open fs-1"></i> <br> <br> No rooms
			found for this hotel.
		</div>

		<%
		}
		%>

		<!-- Back Button -->
		<div class="text-center mt-4">

			<form action="manageHotels" method="get">
				<button type="submit" class="btn btn-back">
					<i class="bi bi-arrow-left"></i> Back to Manage Hotels
				</button>
			</form>

		</div>

	</div>

</body>
</html>