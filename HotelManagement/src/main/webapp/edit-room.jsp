<%@ page import="com.model.Room"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - Edit Room</title>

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

.image-box {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 18px;
	padding: 20px;
}

.room-image-preview {
	width: 100%;
	max-width: 320px;
	height: 220px;
	object-fit: cover;
	border-radius: 16px;
	border: 1px solid rgba(255, 255, 255, 0.08);
}

.btn-update {
	height: 54px;
	border: none;
	border-radius: 14px;
	font-size: 15px;
	font-weight: 600;
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.20);
}

.btn-update:hover {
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
	.form-card {
		padding: 25px;
	}
	.page-title {
		font-size: 24px;
	}
}
</style>

</head>
<body>

	<%
	Room room = (Room) request.getAttribute("room");
	%>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-8">

				<div class="form-card">

					<div class="text-center">

						<div class="top-badge">Admin Room Management Panel</div>

						<h2 class="page-title">Edit Room</h2>

						<p class="page-subtitle">Update room details, pricing,
							availability and premium room image</p>

					</div>

					<form action="editRoom" method="post" enctype="multipart/form-data">

						<!-- Hidden Fields -->
						<input type="hidden" name="roomId" value="<%=room.getRoomId()%>">

						<input type="hidden" name="hotelId" value="<%=room.getHotelId()%>">

						<input type="hidden" name="oldImage"
							value="<%=room.getRoomImage()%>">

						<!-- Room Type -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-door-open"></i>
								Room Type
							</label> <input type="text" name="roomType" class="form-control"
								value="<%=room.getRoomType()%>" required>
						</div>

						<!-- Total Rooms -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-grid"></i>
								Total Rooms
							</label> <input type="number" name="totalRooms" class="form-control"
								value="<%=room.getTotalRooms()%>" required>
						</div>

						<!-- Available Rooms -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-check2-square"></i>
								Available Rooms
							</label> <input type="number" name="availableRooms" class="form-control"
								value="<%=room.getAvailableRooms()%>" required>
						</div>

						<!-- Price -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-cash-stack"></i>
								Price Per Night
							</label> <input type="number" step="0.01" name="price"
								class="form-control" value="<%=room.getPrice()%>" required>
						</div>

						<!-- Status -->
						<div class="mb-3">
							<label class="form-label"> <i class="bi bi-info-circle"></i>
								Status
							</label> <input type="text" name="status" class="form-control"
								value="<%=room.getStatus()%>" required>
						</div>

						<!-- Current Image -->
						<div class="mb-3">

							<label class="form-label"> <i class="bi bi-image"></i>
								Current Room Image
							</label>

							<div class="image-box">

								<%
								if (room.getRoomImage() != null && !room.getRoomImage().isEmpty()) {
								%>

								<img src="room-images/<%=room.getRoomImage()%>"
									class="room-image-preview" alt="Room Image">

								<%
								}
								%>

							</div>

						</div>

						<!-- New Image Upload -->
						<div class="mb-4">
							<label class="form-label"> <i class="bi bi-upload"></i>
								Upload New Image (Optional)
							</label> <input type="file" name="roomImage" class="form-control"
								accept="image/*">
						</div>

						<!-- Submit -->
						<button type="submit" class="btn btn-primary btn-update w-100">
							<i class="bi bi-check-circle"></i> Update Room
						</button>

					</form>

					<!-- Back -->
					<div class="text-center mt-4">

						<form action="manageRooms" method="get">

							<input type="hidden" name="hotelId"
								value="<%=room.getHotelId()%>">

							<button type="submit" class="btn btn-back">
								<i class="bi bi-arrow-left"></i> Back to Manage Rooms
							</button>

						</form>

					</div>

				</div>

			</div>
		</div>
	</div>

</body>
</html>