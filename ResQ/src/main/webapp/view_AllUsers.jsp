<%@ page import="java.util.*,com.model.User"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>ResQ - Manage Users</title>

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

.table thead {
	background: rgba(0, 0, 0, 0.8);
}

.table-hover tbody tr:hover {
	background: rgba(255, 255, 255, 0.06);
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
			<span class="navbar-brand fw-bold">Admin - Users</span>

			<div>
				<a href="admin_dashboard.jsp"
					class="btn btn-outline-light btn-sm me-2"> <i
					class="bi bi-arrow-left"></i> Dashboard
				</a> <a href="<%=request.getContextPath()%>/login.jsp" class="btn btn-light btn-sm"> <i
					class="bi bi-box-arrow-right"></i> Logout
				</a>
			</div>
		</div>
	</nav>

	<!-- MAIN -->
	<div class="container wrapper">

		<div class="table-card">

			<h4 class="mb-3 fw-semibold">All Users</h4>

			<div class="table-responsive">

				<table class="table table-hover align-middle text-center">

					<thead>
						<tr>
							<th>#</th>
							<th>Name</th>
							<th>Email</th>
							<th>Role</th>
							<th>Action</th>
						</tr>
					</thead>

					<tbody>

						<%
						List<User> list = (List<User>) request.getAttribute("users");

						if (list != null && !list.isEmpty()) {

							for (User u : list) {
						%>

						<tr>

							<td><%=u.getId()%></td>

							<td><%=u.getName()%></td>

							<td><%=u.getEmail()%></td>

							<td><span class="badge bg-info px-3 py-2"> <%=u.getRole()%>
							</span></td>

							<td>
								<form action="DeleteUserController" method="post"
									onsubmit="return confirm('Are you sure you want to delete this user?');">

									<input type="hidden" name="id" value="<%=u.getId()%>">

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
							<td colspan="5" style="color: #bbb;">No users found</td>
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