<%@ page import="java.util.List"%>
<%@ page import="com.model.Booking"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - My Bookings</title>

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
	font-size: 32px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 10px;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
}

.success-box {
	background: rgba(34, 197, 94, 0.10);
	border: 1px solid rgba(34, 197, 94, 0.15);
	color: #4ade80;
	border-radius: 18px;
	padding: 18px;
	text-align: center;
	margin-bottom: 25px;
	font-weight: 600;
}

.booking-card {
	background: rgba(10, 18, 35, 0.96);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 24px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.35);
	padding: 30px;
	margin-bottom: 22px;
	backdrop-filter: blur(12px);
}

.booking-title {
	font-size: 24px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 20px;
}

.info-box {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 16px;
	padding: 18px;
	margin-bottom: 15px;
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

.status-confirmed {
	color: #4ade80;
	font-weight: 700;
}

.status-cancelled {
	color: #f87171;
	font-weight: 700;
}

.btn-cancel {
	height: 50px;
	border: none;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	padding: 0 24px;
	background: linear-gradient(135deg, #dc2626, #ef4444);
	box-shadow: 0 12px 30px rgba(239, 68, 68, 0.18);
	color: #ffffff;
}

.btn-cancel:hover {
	transform: translateY(-2px);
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
	.booking-card {
		padding: 24px;
	}
}
</style>

</head>
<body>

	<div class="container">

		<!-- Header -->
		<div class="page-header">

			<div class="top-badge">User Reservation Panel</div>

			<h2 class="page-title">My Bookings</h2>

			<p class="page-subtitle">View your booking history and manage
				your hotel reservations easily</p>

		</div>

		<!-- Success Message -->
		<%
		if (request.getParameter("success") != null) {
		%>

		<div class="success-box">
			<i class="bi bi-check-circle-fill"></i> Booking Confirmed
			Successfully!
		</div>

		<%
		}
		%>

		<!-- Booking List -->
		<%
		List<Booking> bookingList = (List<Booking>) request.getAttribute("bookingList");
		%>

		<%
		if (bookingList != null && !bookingList.isEmpty()) {
			for (Booking booking : bookingList) {
		%>

		<div class="booking-card">

			<h4 class="booking-title">
				Booking ID:
				<%=booking.getBookingId()%>
			</h4>

			<div class="row">

				<div class="col-md-6">

					<div class="info-box">
						<div class="info-label">Check-In Date</div>

						<div class="info-value">
							<%=booking.getCheckIn()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Check-Out Date</div>

						<div class="info-value">
							<%=booking.getCheckOut()%>
						</div>
					</div>

				</div>

				<div class="col-md-6">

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

					<div class="info-box">
						<div class="info-label">Booking Status</div>

						<div class="info-value">
							<span
								class="<%=booking.getBookingStatus().equalsIgnoreCase("Cancelled") ? "status-cancelled" : "status-confirmed"%>">
								<%=booking.getBookingStatus()%>
							</span>
						</div>
					</div>

				</div>

			</div>

			<!-- Cancel Booking Button -->
			<%
			if (!booking.getBookingStatus().equalsIgnoreCase("Cancelled")) {
			%>

			<form action="cancelBooking" method="post">

				<input type="hidden" name="bookingId"
					value="<%=booking.getBookingId()%>">

				<button type="submit" class="btn btn-cancel"
					onclick="return confirm('Are you sure you want to cancel this booking?');">

					<i class="bi bi-x-circle"></i> Cancel Booking

				</button>

			</form>

			<%
			}
			%>

		</div>

		<%
		}
		} else {
		%>

		<div class="empty-box">
			<i class="bi bi-calendar-x fs-1"></i> <br> <br> No bookings
			found.
		</div>

		<%
		}
		%>

		<!-- Back Button -->
		<div class="text-center mt-4">

			<form action="user-dashboard.jsp" method="get">
				<button type="submit" class="btn btn-back">
					<i class="bi bi-arrow-left"></i> Back to Dashboard
				</button>
			</form>

		</div>

	</div>

</body>
</html>