<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Report Accident</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
body {
	min-height: 100vh;
	background: linear-gradient(rgba(0, 0, 0, 0.75), rgba(0, 0, 0, 0.9)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	font-family: 'Segoe UI', sans-serif;
	color: white;
}

/* NAVBAR */
.navbar {
	background: rgba(0, 0, 0, 0.9) !important;
	backdrop-filter: blur(12px);
}

/* WRAPPER */
.wrapper {
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 30px 15px;
}

/* CARD */
.report-card {
	background: rgba(255, 255, 255, 0.08);
	backdrop-filter: blur(15px);
	border-radius: 20px;
	padding: 30px;
	width: 100%;
	max-width: 520px;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.5);
}

/* INPUTS */
.form-control, .form-select, textarea {
	background: rgba(255, 255, 255, 0.2);
	border: none;
	color: white;
	padding: 10px;
}

.form-control:focus, .form-select:focus, textarea:focus {
	background: rgba(255, 255, 255, 0.3);
	color: white;
	box-shadow: none;
}

.form-control::placeholder, textarea::placeholder {
	color: #ccc;
}

.form-select option {
	color: black;
}

/* LABEL */
.form-label {
	font-size: 0.9rem;
	color: #ccc;
}

/* BUTTON */
.btn-submit {
	background: #dc3545;
	border: none;
	border-radius: 30px;
	padding: 12px;
	font-weight: 500;
	transition: 0.3s;
}

.btn-submit:hover {
	background: #bb2d3b;
	transform: translateY(-2px);
}

/* SMALL TEXT */
.helper-text {
	font-size: 0.85rem;
	color: #bbb;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar navbar-dark">
		<div class="container">
			<span class="navbar-brand fw-bold">Report Emergency</span> <a
				href="public_dashboard.jsp" class="btn btn-outline-light btn-sm">
				<i class="bi bi-arrow-left"></i> Back
			</a>
		</div>
	</nav>

	<!-- MAIN -->
	<div class="wrapper">

		<div class="report-card">

			<div class="text-center mb-4">
				<h3 class="fw-bold">Report Accident</h3>
				<p class="helper-text">Provide details to alert nearby
					responders instantly</p>
			</div>

			<form action="ReportAccidentController" method="post"
				enctype="multipart/form-data">

				<!-- STATE -->
				<div class="mb-3">
					<label class="form-label">Select State</label> <select id="state"
						name="state" class="form-select" required
						onchange="showDistricts()">
						<option value="">Choose State</option>
						<option value="Andhra Pradesh">Andhra Pradesh</option>
						<option value="Telangana">Telangana</option>
					</select>
				</div>

				<!-- TG DISTRICTS -->
				<select id="tsDistricts" name="districtTS" class="form-select mb-3"
					style="display: none;">
					<option value="">Select District</option>
					<option>Adilabad</option>
					<option>Bhadradri Kothagudem</option>
					<option>Hyderabad</option>
					<option>Jagtial</option>
					<option>Jangaon</option>
					<option>Jayashankar Bhupalpally</option>
					<option>Jogulamba Gadwal</option>
					<option>Kamareddy</option>
					<option>Karimnagar</option>
					<option>Khammam</option>
					<option>Komaram Bheem</option>
					<option>Mahabubabad</option>
					<option>Mahabubnagar</option>
					<option>Mancherial</option>
					<option>Medak</option>
					<option>Medchal-Malkajgiri</option>
					<option>Mulugu</option>
					<option>Nagarkurnool</option>
					<option>Nalgonda</option>
					<option>Narayanpet</option>
					<option>Nirmal</option>
					<option>Nizamabad</option>
					<option>Peddapalli</option>
					<option>Rajanna Sircilla</option>
					<option>Rangareddy</option>
					<option>Sangareddy</option>
					<option>Siddipet</option>
					<option>Suryapet</option>
					<option>Vikarabad</option>
					<option>Wanaparthy</option>
					<option>Warangal Rural</option>
					<option>Warangal Urban</option>
					<option>Yadadri Bhuvanagiri</option>
				</select>

				<!-- AP DISTRICTS -->
				<select id="apDistricts" name="districtAP" class="form-select mb-3"
					style="display: none;">
					<option value="">Select District</option>
					<option>Anantapur</option>
					<option>Annamayya</option>
					<option>Bapatla</option>
					<option>Chittoor</option>
					<option>East Godavari</option>
					<option>Eluru</option>
					<option>Guntur</option>
					<option>Kadapa</option>
					<option>Kakinada</option>
					<option>Konaseema</option>
					<option>Krishna</option>
					<option>Kurnool</option>
					<option>Nandyal</option>
					<option>Nellore</option>
					<option>NTR</option>
					<option>Palnadu</option>
					<option>Parvathipuram Manyam</option>
					<option>Prakasam</option>
					<option>Srikakulam</option>
					<option>Sri Sathya Sai</option>
					<option>Tirupati</option>
					<option>Visakhapatnam</option>
					<option>Vizianagaram</option>
					<option>West Godavari</option>
				</select>

				<!-- DESCRIPTION -->
				<div class="mb-3">
					<label class="form-label">Accident Description</label>
					<textarea name="description" class="form-control"
						placeholder="Describe what happened..." required></textarea>
				</div>

				<!-- PHOTO -->
				<div class="mb-3">
					<label class="form-label"> <i class="bi bi-camera-fill"></i>
						Upload Photo (optional)
					</label> <input type="file" name="photo" accept="image/*"
						class="form-control">
				</div>

				<!-- SUBMIT -->
				<button class="btn btn-submit w-100">
					<i class="bi bi-send-fill"></i> Submit Emergency Report
				</button>

			</form>

		</div>

	</div>

	<script>
		function showDistricts() {
			let state = document.getElementById("state").value;
			let ap = document.getElementById("apDistricts");
			let ts = document.getElementById("tsDistricts");

			ap.style.display = "none";
			ts.style.display = "none";

			if (state === "Andhra Pradesh") {
				ap.style.display = "block";
			} else if (state === "Telangana") {
				ts.style.display = "block";
			}
		}
	</script>

</body>
</html>