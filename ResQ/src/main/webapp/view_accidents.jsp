<%@ page import="java.util.*,com.model.Accident"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<title>ResQ - Emergency Alerts</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background: linear-gradient(rgba(0,0,0,0.75), rgba(0,0,0,0.9)),
	url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	color: white;
}

/* NAVBAR */
.navbar {
	background: rgba(0,0,0,0.85) !important;
	backdrop-filter: blur(10px);
}

/* WRAPPER */
.wrapper {
	padding: 30px 15px;
}

/* GLASS TABLE */
.table-container {
	background: rgba(255,255,255,0.08);
	backdrop-filter: blur(12px);
	border-radius: 20px;
	padding: 20px;
	box-shadow: 0 8px 30px rgba(0,0,0,0.4);
}

/* TABLE */
.table {
	color: white;
}

.table thead {
	background: rgba(0,0,0,0.7);
}

.table-hover tbody tr:hover {
	background: rgba(255,255,255,0.05);
}

/* IMAGE */
img {
	border-radius: 10px;
}

/* BUTTON */
.btn {
	border-radius: 20px;
}
</style>

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark">
	<div class="container">
		<span class="navbar-brand fw-bold">ResQ Alerts</span>

		<a href="volunteer_dashboard.jsp" class="btn btn-outline-light btn-sm me-2">
			Dashboard
		</a>

		<a href="<%=request.getContextPath()%>/login.jsp" class="btn btn-light btn-sm">
			<i class="bi bi-box-arrow-right"></i> Logout
		</a>
	</div>
</nav>

<!-- MAIN -->
<div class="container wrapper">

	<h3 class="text-center mb-4">Emergency Alerts</h3>

	<div class="table-container">

		<div class="table-responsive">

			<table class="table table-hover align-middle text-center">

				<thead>
					<tr>
						<th>ID</th>
						<th>Location</th>
						<th>Description</th>
						<th>Status</th>
						<th>Photo</th>
						<th>Action</th>
					</tr>
				</thead>

				<tbody>

					<%
					List<Accident> list = (List<Accident>) request.getAttribute("accidents");

					if (list != null && !list.isEmpty()) {

						for (Accident a : list) {
					%>

					<tr>

						<td><%=a.getId()%></td>

						<td><%=a.getLocation()%></td>

						<td><%=a.getDescription()%></td>

						<td>
							<%
							String status = a.getStatus();
							String color = "secondary";

							if ("REPORTED".equals(status))
								color = "warning";
							else if ("RESPONDING".equals(status))
								color = "primary";
							else if ("HELPING".equals(status))
								color = "info";
							else if ("RESOLVED".equals(status))
								color = "success";
							%>

							<span class="badge bg-<%=color%> px-3 py-2">
								<%=status%>
							</span>
						</td>

						<td>
							<%
							if (a.getPhoto() != null && !a.getPhoto().isEmpty()) {
							%>
								<img src="uploads/<%=a.getPhoto()%>" width="90" height="70">
							<%
							} else {
							%>
								<span style="color:#ccc;">No Image</span>
							<%
							}
							%>
						</td>

						<td>
							<%
							if ("REPORTED".equals(a.getStatus())) {
							%>

							<form action="acceptAccident" method="post">
								<input type="hidden" name="id" value="<%=a.getId()%>">
								<button class="btn btn-success btn-sm w-100">
									<i class="bi bi-check-circle"></i> Accept
								</button>
							</form>

							<%
							} else if ("RESPONDING".equals(a.getStatus()) || "HELPING".equals(a.getStatus())) {
							%>

							<form action="resolveEmergency" method="post">
								<input type="hidden" name="id" value="<%=a.getId()%>">
								<button class="btn btn-warning btn-sm w-100">
									<i class="bi bi-check2-square"></i> Resolve
								</button>
							</form>

							<%
							} else {
							%>

							<button class="btn btn-secondary btn-sm w-100" disabled>
								<%=a.getStatus()%>
							</button>

							<%
							}
							%>
						</td>

					</tr>

					<%
					}
					} else {
					%>

					<tr>
						<td colspan="6" class="text-center" style="color:#ccc;">
							No emergency alerts available
						</td>
					</tr>

					<%
					}
					%>

				</tbody>

			</table>

		</div>

	</div>

</div>

</body>
</html>