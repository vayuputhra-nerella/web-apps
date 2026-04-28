<%@ page import="java.util.List"%>
<%@ page import="com.model.Review"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - Admin Reviews</title>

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
	border: 1px solid rgba(96, 165, 250, 0.20);
	color: #93c5fd;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 15px;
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
	margin: 0;
	line-height: 1.7;
}

.review-card {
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

.review-title {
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

.rating-box {
	display: inline-block;
	padding: 10px 18px;
	border-radius: 50px;
	font-size: 14px;
	font-weight: 600;
	background: rgba(250, 204, 21, 0.10);
	color: #facc15;
	border: 1px solid rgba(250, 204, 21, 0.15);
	margin-bottom: 18px;
}

.comment-box {
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid rgba(255, 255, 255, 0.05);
	border-radius: 16px;
	padding: 20px;
	margin-top: 15px;
}

.comment-title {
	font-size: 14px;
	font-weight: 600;
	color: #93c5fd;
	margin-bottom: 10px;
}

.comment-text {
	font-size: 14px;
	line-height: 1.7;
	color: #e2e8f0;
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

			<div class="badge-top">Admin Review Monitoring Panel</div>

			<h2 class="page-title">All User Reviews</h2>

			<p class="page-subtitle">Monitor customer feedback, ratings, and
				guest experiences across all hotels in the StayEase platform</p>

		</div>

		<%
		List<Review> reviewList = (List<Review>) request.getAttribute("reviewList");
		%>

		<%
		if (reviewList != null && !reviewList.isEmpty()) {
		%>

		<%
		for (Review review : reviewList) {
		%>

		<div class="card review-card">
			<div class="card-body">

				<h4 class="review-title">
					<i class="bi bi-chat-square-text"></i> Review ID:
					<%=review.getReviewId()%>
				</h4>

				<div class="info-grid">

					<div class="info-box">
						<div class="info-label">User ID</div>
						<div class="info-value">
							<%=review.getUserId()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Hotel ID</div>
						<div class="info-value">
							<%=review.getHotelId()%>
						</div>
					</div>

					<div class="info-box">
						<div class="info-label">Review Date</div>
						<div class="info-value">
							<%=review.getReviewDate()%>
						</div>
					</div>

				</div>

				<div class="rating-box">
					⭐ Rating:
					<%=review.getRating()%>
					/ 5
				</div>

				<div class="comment-box">
					<div class="comment-title">Guest Comment</div>

					<div class="comment-text">
						<%=review.getComment()%>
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
			<i class="bi bi-inbox fs-1"></i> <br> <br> No reviews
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