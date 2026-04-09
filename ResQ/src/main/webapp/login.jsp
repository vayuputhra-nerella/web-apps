<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Login</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
body {
	height: 100vh;
	font-family: 'Segoe UI', sans-serif;
	background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.85)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
}

/* MAIN LAYOUT */
.auth-container {
	height: 100vh;
	display: flex;
	align-items: center;
}

/* LEFT SIDE (BRANDING) */
.branding {
	color: white;
	padding: 40px;
}

.branding h1 {
	font-weight: 700;
	font-size: 2.8rem;
}

.branding p {
	opacity: 0.85;
	font-size: 1.1rem;
}

/* LOGIN CARD */
.login-card {
	background: rgba(255, 255, 255, 0.1);
	backdrop-filter: blur(15px);
	border-radius: 20px;
	padding: 35px;
	color: white;
	box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);
}

/* INPUTS */
.form-control {
	background: rgba(255, 255, 255, 0.2);
	border: none;
	color: white;
	padding: 10px;
}

.form-control:focus {
	box-shadow: none;
	background: rgba(255, 255, 255, 0.3);
	color: white;
}

.form-control::placeholder {
	color: #ddd;
}

.input-group-text {
	background: rgba(255, 255, 255, 0.2);
	border: none;
	color: white;
}

/* BUTTON */
.btn-login {
	background: #dc3545;
	border: none;
	border-radius: 30px;
	padding: 12px;
	font-weight: 500;
	transition: 0.3s;
}

.btn-login:hover {
	background: #bb2d3b;
	transform: translateY(-2px);
}

/* LINKS */
a {
	color: #fff;
	text-decoration: none;
}

a:hover {
	text-decoration: underline;
}
</style>

</head>

<body>
	<!-- NAVBAR -->
	<nav class="navbar navbar-dark position-absolute w-100"
		style="top: 0; z-index: 10;">
		<div class="container">
			<span class="navbar-brand fw-bold">ResQ</span> <a
				href="<%=request.getContextPath()%>/index.jsp"
				class="btn btn-outline-light btn-sm"> <i
				class="bi bi-house-door-fill"></i> Home
			</a>
		</div>
	</nav>

	<div class="container auth-container">
		<div class="row w-100 align-items-center">

			<!-- LEFT SIDE -->
			<div class="col-md-6 d-none d-md-block branding">
				<h1>ResQ</h1>
				<p class="mt-3">Smart emergency response system connecting
					hospitals, volunteers, and accident victims in real-time.</p>
			</div>

			<!-- RIGHT SIDE LOGIN -->
			<div class="col-md-5 offset-md-1">
				<div class="login-card">

					<h3 class="text-center mb-3">Welcome Back</h3>
					<p class="text-center mb-4">Login to continue</p>

					<form action="LoginController" method="post">

						<!-- EMAIL -->
						<div class="input-group mb-3">
							<span class="input-group-text"> <i
								class="bi bi-envelope-fill"></i>
							</span> <input type="email" name="email" class="form-control"
								placeholder="Email Address" required>
						</div>

						<!-- PASSWORD -->
						<div class="input-group mb-3">
							<span class="input-group-text"> <i class="bi bi-lock-fill"></i>
							</span> <input type="password" name="password" class="form-control"
								placeholder="Password" required>
						</div>

						<!-- LOGIN BUTTON -->
						<button class="btn btn-login w-100 mb-3">
							<i class="bi bi-box-arrow-in-right"></i> Login
						</button>

						<!-- REGISTER -->
						<p class="text-center">
							New user? <a href="register.jsp">Create Account</a>
						</p>

					</form>

				</div>
			</div>

		</div>
	</div>

</body>
</html>