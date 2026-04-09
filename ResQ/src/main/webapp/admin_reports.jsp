<%@ page import="java.util.*,com.model.Accident"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Manage Accidents</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">

<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background: linear-gradient(rgba(0, 0, 0, 0.8), rgba(0, 0, 0, 0.9)),
		url('https://images.unsplash.com/photo-1580281657521-3c8b9d98dc32');
	background-size: cover;
	background-position: center;
	color: white;
}

/* NAVBAR */
.navbar {
	background: rgba(0, 0, 0, 0.9) !important;
	backdrop-filter: blur(12px);
}

/* WRAPPER */
.wrapper {
	padding: 30px 15px;
}

/* CARD */
.table-card {
	background: rgba(255, 255, 255, 0.07);
	backdrop-filter: blur(14px);
	border-radius: 20px;
	padding: 20px;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.5);
}

/* TABLE */
.table {
	color: white;
	margin-bottom: 0;
}

.table th, .table td {
	vertical-align: middle;
}

.table thead {
	background: rgba(0, 0, 0, 0.85);
}

.table-hover tbody tr:hover {
	background: rgba(255, 255, 255, 0.06);
}

/* BADGE */
.badge {
	font-size: 0.75rem;
	padding: 6px 12px;
	border-radius: 20px;
}

/* BUTTON */
.btn {
	border-radius: 25px;
	font-size: 0.85rem;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<nav class="navbar navbar-dark shadow-sm">
		<div class="container">
			<span class="navbar-brand fw-bold">ResQ Admin - Accidents</span>

			<div>
				<a href="<%=request.getContextPath()%>/admin_dashboard.jsp"
					class="btn btn-outline-light btn-sm me-2"> <i
					class="bi bi-arrow-left"></i> Dashboard
				</a> <a href="<%=request.getContextPath()%>/login.jsp"
					class="btn btn-light btn-sm"> <i class="bi bi-box-arrow-right"></i>
					Logout
				</a>
			</div>
		</div>
	</nav>

	<!-- MAIN -->
	<div class="container wrapper">

		<div class="table-card">

			<h4 class="mb-3 fw-semibold">Manage Accident Reports</h4>

			<div class="table-responsive">

				<table class="table table-hover text-center align-middle">

					<thead>
						<tr>
							<th>#</th>
							<th>Location</th>
							<th>Description</th>
							<th>Status</th>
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
								%> <span class="badge bg-<%=color%>"> <%=status%>
							</span>
							</td>

							<td>
								<form
									action="<%=request.getContextPath()%>/DeleteAccidentController"
									method="post"
									onsubmit="return confirm('Are you sure you want to delete this report?');">

									<input type="hidden" name="id" value="<%=a.getId()%>">

									<button class="btn btn-danger btn-sm">
										<i class="bi bi-trash"></i> Delete
									</button>
								</form>
							</td>

						</tr>

						<%
						}
						} else {
						%>

						<tr>
							<td colspan="5" style="color: #bbb;">No accident reports
								found</td>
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