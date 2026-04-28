<%@ page import="java.util.List"%>
<%@ page import="com.model.Hotel"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - Available Hotels</title>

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

.rating-badge {
	display: inline-block;
	padding: 10px 16px;
	border-radius: 50px;
	background: rgba(34, 197, 94, 0.10);
	border: 1px solid rgba(34, 197, 94, 0.15);
	color: #4ade80;
	font-size: 14px;
	font-weight: 600;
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
	margin-top: 18px;
}

.btn-view {
	height: 52px;
	border: none;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.20);
	padding: 0 28px;
	margin-top: 20px;
}

.btn-view:hover {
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
	.card-body {
		padding: 24px;
	}
	.d-flex.justify-content-between {
		flex-direction: column;
		gap: 20px;
	}
}
</style>

</head>
<body>

	<div class="container">

		<!-- Header -->
		<div class="page-header">

			<div class="top-badge">Premium Hotel Search Results</div>

			<h2 class="page-title">Available Hotels</h2>

			<p class="page-subtitle">Explore the best hotels based on your
				selected destination and preferences</p>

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

				<div class="d-flex justify-content-between align-items-start">

					<div>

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
							<strong>Description:</strong>
							<%=hotel.getDescription()%>
						</p>

					</div>

					<div class="text-md-end">

						<div class="rating-badge">
							⭐
							<%=hotel.getRating()%>
						</div>

						<div class="price-box">
							₹
							<%=hotel.getPricePerNight()%>
							/ night
						</div>

						<br> <a href="viewHotel?hotelId=<%=hotel.getHotelId()%>"
							class="btn btn-primary btn-view"> View Details </a>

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
			<i class="bi bi-search fs-1"></i> <br> <br> No hotels found
			for your search.
		</div>

		<%
		}
		%>

		<div class="text-center mt-4">
			<a href="user-dashboard.jsp" class="btn btn-back"> <i
				class="bi bi-arrow-left"></i> Back to Search
			</a>
		</div>

	</div>

</body>
</html>