<%@ page import="java.util.List"%>
<%@ page import="com.model.Booking"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - All Bookings</title>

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
	margin-bottom: 8px;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin: 0;
}

.booking-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	margin-bottom: 22px;
	overflow: hidden;
}

.card-body {
	padding: 30px;
}

.booking-title {
	font-size: 22px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 20px;
}

.info-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
	gap: 16px;
	margin-bottom: 20px;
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

.status-box {
	display: inline-block;
	padding: 10px 18px;
	border-radius: 50px;
	font-size: 14px;
	font-weight: 600;
	background: rgba(34, 197, 94, 0.12);
	color: #4ade80;
	border: 1px solid rgba(34, 197, 94, 0.15);
	margin-bottom: 18px;
}

.cancel-btn {
	height: 48px;
	border: none;
	border-radius: 12px;
	font-weight: 600;
	padding: 0 24px;
	background: linear-gradient(135deg, #dc2626, #ef4444);
	box-shadow: 0 10px 25px rgba(239, 68, 68, 0.18);
}

.cancel-btn:hover {
	transform: translateY(-2px);
}

.empty-box {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	padding: 40px;
	text-align: center;
	color: #94a3b8;
	font-size: 16px;
}

.back-btn {
	height: 52px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 28px;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

.back-btn:hover {
	background: rgba(255, 255, 255, 0.08);
	color: #ffffff;
}

@media ( max-width : 768px) {
	.page-header {
		padding: 28px 22px;
	}
	.card-body {
		padding: 22px;
	}
	.page-title {
		font-size: 24px;
	}
}
</style>

</head>
<body>

	<div class="container">

		<!-- Header -->
		<div class="page-header">
			<div class="badge-top">Admin Booking Management Panel</div>

			<h2 class="page-title">All User Bookings</h2>

			<p class="page-subtitle">Monitor, manage and cancel hotel
				bookings across the StayEase platform</p>
		</div>

		<%
		List<Booking> bookingList = (List<Booking>) request.getAttribute("bookingList");
		%>

		<%
		if (bookingList != null && !bookingList.isEmpty()) {
		%>

		<%
		for (Booking booking : bookingList) {
		%>

		<div class="card booking-card">
			<div class="card-body">

				<h4 class="booking-title">
					<i class="bi bi-receipt"></i> Booking ID:
					<%=booking.getBookingId()%>
				</h4>

				<div class="info-grid">

					<div class="info-box">
						<div class="info-label">User ID</div>
						<div class="info-value">
							<%=booking.getUserId()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Room ID</div>
						<div class="info-value">
							<%=booking.getRoomId()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Check-In</div>
						<div class="info-value">
							<%=booking.getCheckIn()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Check-Out</div>
						<div class="info-value">
							<%=booking.getCheckOut()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Rooms Booked</div>
						<div class="info-value">
							<%=booking.getRoomsBooked()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Total Amount</div>
						<div class="info-value">
							₹
							<%=booking.getTotalAmount()%>
						</div>
					</div>

				</div>

				<div class="status-box">
					Status:
					<%=booking.getBookingStatus()%>
				</div>

				<br>

				<%
				if (!"CANCELLED".equals(booking.getBookingStatus())) {
				%>

				<a href="cancelBooking?bookingId=<%=booking.getBookingId()%>"
					class="btn btn-danger cancel-btn"> <i class="bi bi-x-circle"></i>
					Cancel Booking
				</a>

				<%
				}
				%>

			</div>
		</div>

		<%
		}
		%>

		<%
		} else {
		%>

		<div class="empty-box">
			<i class="bi bi-inbox fs-1"></i> <br> <br> No bookings
			found.
		</div>

		<%
		}
		%>

		<div class="text-center mt-4">
			<a href="admin-dashboard.jsp" class="btn back-btn"> <i
				class="bi bi-arrow-left"></i> Back to Dashboard
			</a>
		</div>

	</div>

</body>
</html>