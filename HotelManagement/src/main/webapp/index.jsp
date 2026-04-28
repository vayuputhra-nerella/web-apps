<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>StayEase - Premium Registration</title>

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
	background-image: radial-gradient(circle at top right, rgba(37, 99, 235, 0.25),
		transparent 30%),
		radial-gradient(circle at bottom left, rgba(59, 130, 246, 0.15),
		transparent 35%);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 30px 15px;
	color: #fff;
}

.register-card {
	background: rgba(10, 18, 35, 0.95);
	border: 1px solid rgba(255, 255, 255, 0.08);
	border-radius: 28px;
	overflow: hidden;
	box-shadow: 0 25px 80px rgba(0, 0, 0, 0.45);
	backdrop-filter: blur(14px);
}

.left-section {
	background: linear-gradient(160deg, #0f172a, #111827);
	padding: 55px 42px;
	height: 100%;
	position: relative;
	border-right: 1px solid rgba(255, 255, 255, 0.06);
}

.badge-top {
	display: inline-block;
	padding: 8px 16px;
	border-radius: 50px;
	background: rgba(59, 130, 246, 0.12);
	border: 1px solid rgba(96, 165, 250, 0.2);
	color: #93c5fd;
	font-size: 13px;
	font-weight: 600;
	margin-bottom: 25px;
}

.logo {
	font-size: 34px;
	font-weight: 700;
	color: #ffffff;
	display: flex;
	align-items: center;
	gap: 10px;
}

.logo i {
	color: #60a5fa;
	font-size: 32px;
}

.tagline {
	font-size: 21px;
	font-weight: 600;
	color: #60a5fa;
	margin: 18px 0;
}

.description {
	font-size: 15px;
	line-height: 1.8;
	color: #cbd5e1;
}

.features {
	margin-top: 35px;
}

.features p {
	font-size: 15px;
	margin-bottom: 16px;
	color: #e2e8f0;
	display: flex;
	align-items: center;
	gap: 12px;
}

.features i {
	color: #3b82f6;
	font-size: 16px;
}

.stats {
	margin-top: 35px;
	display: flex;
	gap: 15px;
	flex-wrap: wrap;
}

.stat-box {
	flex: 1;
	min-width: 100px;
	padding: 15px;
	border-radius: 16px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid rgba(255, 255, 255, 0.05);
	text-align: center;
}

.stat-number {
	font-size: 20px;
	font-weight: 700;
	color: #ffffff;
}

.stat-text {
	font-size: 12px;
	color: #94a3b8;
	margin-top: 5px;
}

.right-section {
	padding: 50px 45px;
	background: rgba(15, 23, 42, 0.88);
}

.form-title {
	font-size: 30px;
	font-weight: 700;
	color: #ffffff;
	margin-bottom: 8px;
}

.form-subtitle {
	font-size: 14px;
	color: #94a3b8;
	margin-bottom: 30px;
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

.form-control::placeholder {
	color: #94a3b8;
}

.form-control:focus {
	background: rgba(255, 255, 255, 0.06);
	color: #ffffff;
	border-color: #3b82f6;
	box-shadow: 0 0 0 0.15rem rgba(59, 130, 246, 0.12);
}

.btn-register {
	height: 54px;
	border: none;
	border-radius: 14px;
	font-size: 15px;
	font-weight: 600;
	background: linear-gradient(135deg, #2563eb, #3b82f6);
	box-shadow: 0 12px 30px rgba(37, 99, 235, 0.25);
	transition: 0.3s;
}

.btn-register:hover {
	transform: translateY(-2px);
}

.divider {
	text-align: center;
	margin: 25px 0;
	color: #64748b;
	font-size: 14px;
	position: relative;
}

.divider::before, .divider::after {
	content: "";
	position: absolute;
	top: 50%;
	width: 40%;
	height: 1px;
	background: rgba(255, 255, 255, 0.08);
}

.divider::before {
	left: 0;
}

.divider::after {
	right: 0;
}

.google-btn {
	height: 52px;
	border-radius: 14px;
	border: 1px solid rgba(255, 255, 255, 0.08);
	background: rgba(255, 255, 255, 0.03);
	color: #ffffff;
	font-weight: 600;
	width: 100%;
}

.google-btn:hover {
	background: rgba(255, 255, 255, 0.06);
}

.terms {
	font-size: 13px;
	color: #94a3b8;
}

.login-text {
	font-size: 14px;
	color: #94a3b8;
}

.login-text a {
	color: #60a5fa;
	font-weight: 600;
	text-decoration: none;
}

.login-text a:hover {
	text-decoration: underline;
}

@media ( max-width : 768px) {
	.left-section {
		padding: 40px 30px;
		border-right: none;
		border-bottom: 1px solid rgba(255, 255, 255, 0.06);
	}
	.right-section {
		padding: 40px 30px;
	}
	.form-title {
		font-size: 24px;
	}
}
</style>
</head>
<body>

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-11">

				<div class="card register-card">
					<div class="row g-0">

						<!-- LEFT SIDE -->
						<div class="col-md-5">
							<div
								class="left-section d-flex flex-column justify-content-center">

								<div class="badge-top">Trusted by 10,000+ Travelers</div>

								<h2 class="logo">
									<i class="bi bi-building"></i> StayEase
								</h2>

								<h4 class="tagline">Premium Hotel Booking Experience</h4>

								<p class="description">Register once, login anytime, and
									discover premium hotels based on your location, budget,
									ratings, and room availability. Enjoy a smarter, faster, and
									luxurious booking experience.</p>

								<div class="features">
									<p>
										<i class="bi bi-geo-alt-fill"></i> Choose destination after
										login
									</p>

									<p>
										<i class="bi bi-star-fill"></i> Filter by rating & budget
									</p>

									<p>
										<i class="bi bi-calendar-check-fill"></i> Fast and secure
										booking
									</p>

									<p>
										<i class="bi bi-chat-left-text-fill"></i> Reviews, support &
										cancellation
									</p>
								</div>

								<div class="stats">
									<div class="stat-box">
										<div class="stat-number">500+</div>
										<div class="stat-text">Hotels</div>
									</div>

									<div class="stat-box">
										<div class="stat-number">10K+</div>
										<div class="stat-text">Users</div>
									</div>

									<div class="stat-box">
										<div class="stat-number">24/7</div>
										<div class="stat-text">Support</div>
									</div>
								</div>

							</div>
						</div>

						<!-- RIGHT SIDE -->
						<div class="col-md-7">
							<div class="right-section">

								<h3 class="form-title text-center">Create Your Account</h3>

								<p class="form-subtitle text-center">Join StayEase and start
									booking smarter</p>

								<form action="register" method="post">

									<div class="mb-3">
										<label class="form-label">Full Name</label> <input type="text"
											name="name" class="form-control"
											placeholder="Enter your full name" required>
									</div>

									<div class="mb-3">
										<label class="form-label">Email Address</label> <input
											type="email" name="email" class="form-control"
											placeholder="Enter your email" required>
									</div>

									<div class="mb-3">
										<label class="form-label">Password</label> <input
											type="password" name="password" class="form-control"
											placeholder="Create password" required>
									</div>

									<div class="mb-3">
										<label class="form-label">Phone Number</label> <input
											type="text" name="phone" class="form-control"
											placeholder="Enter phone number" required>
									</div>

									<div class="form-check mb-4">
										<input class="form-check-input" type="checkbox" required>
										<label class="form-check-label terms"> I agree to the
											Terms & Conditions </label>
									</div>

									<button type="submit"
										class="btn btn-primary btn-register w-100">Register
										Now</button>

									<div class="divider">OR</div>

									<button type="button" class="google-btn">
										<i class="bi bi-google"></i> Continue with Google
									</button>

									<div class="text-center mt-4 login-text">
										Already have an account? <a href="login.jsp">Login Here</a>
									</div>

								</form>

							</div>
						</div>

					</div>
				</div>

			</div>
		</div>
	</div>

</body>
</html>