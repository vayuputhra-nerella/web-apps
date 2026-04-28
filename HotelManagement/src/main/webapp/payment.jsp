<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>StayEase - Confirm Booking</title>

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

.payment-card {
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
	margin-bottom: 10px;
}

.page-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin-bottom: 30px;
}

.summary-box {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 20px;
	padding: 28px;
	margin-bottom: 30px;
}

.summary-title {
	font-size: 20px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 20px;
}

.summary-item {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 14px 0;
	border-bottom: 1px solid rgba(255, 255, 255, 0.05);
}

.summary-item:last-child {
	border-bottom: none;
}

.summary-label {
	font-size: 14px;
	color: #94a3b8;
	font-weight: 500;
}

.summary-value {
	font-size: 15px;
	font-weight: 600;
	color: #ffffff;
}

.total-amount {
	background: rgba(34, 197, 94, 0.10);
	border: 1px solid rgba(34, 197, 94, 0.15);
	border-radius: 16px;
	padding: 18px 22px;
	margin-top: 20px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.total-label {
	font-size: 15px;
	font-weight: 600;
	color: #4ade80;
}

.total-value {
	font-size: 26px;
	font-weight: 700;
	color: #4ade80;
}

.btn-confirm {
	height: 56px;
	border: none;
	border-radius: 14px;
	font-size: 15px;
	font-weight: 600;
	background: linear-gradient(135deg, #16a34a, #22c55e);
	box-shadow: 0 12px 30px rgba(34, 197, 94, 0.18);
	color: #ffffff;
}

.btn-confirm:hover {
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
	.payment-card {
		padding: 25px;
	}
	.page-title {
		font-size: 24px;
	}
	.total-value {
		font-size: 22px;
	}
}
</style>

</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-7">

				<div class="card payment-card">

					<div class="text-center">

						<div class="top-badge">Secure Booking Confirmation</div>

						<h2 class="page-title">Confirm Your Booking</h2>

						<p class="page-subtitle">Review your reservation details
							before completing payment</p>

					</div>

					<div class="summary-box">

						<h5 class="summary-title">
							<i class="bi bi-receipt"></i> Booking Summary
						</h5>

						<div class="summary-item">
							<div class="summary-label">Hotel Name</div>

							<div class="summary-value">Marriott Hotel</div>
						</div>

						<div class="summary-item">
							<div class="summary-label">Room Type</div>

							<div class="summary-value">Deluxe Room</div>
						</div>

						<div class="summary-item">
							<div class="summary-label">Check-in</div>

							<div class="summary-value">20 April 2026</div>
						</div>

						<div class="summary-item">
							<div class="summary-label">Check-out</div>

							<div class="summary-value">22 April 2026</div>
						</div>

						<div class="total-amount">
							<div class="total-label">Total Amount</div>

							<div class="total-value">₹5000</div>
						</div>

					</div>

					<form action="confirmBooking" method="post">

						<button type="submit" class="btn btn-success btn-confirm w-100">
							<i class="bi bi-check-circle"></i> Pay & Confirm Booking
						</button>

					</form>

				</div>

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