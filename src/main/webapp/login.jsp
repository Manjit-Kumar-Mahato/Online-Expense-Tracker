<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Tracker - Login</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f5f7fa;
}

.login-card {
	border-radius: 10px;
}
</style>

<%@ include file="components/all_css.jsp"%>


</head>
<body>

	<%@ include file="components/navbar.jsp"%>


	<div class="container">

		<div class="row justify-content-center align-items-center vh-100">

			<div class="col-md-5">

				<div class="card shadow login-card">

					<div class="card-header text-center bg-dark text-white">
						<h4>Expense Tracker Login</h4>
					</div>

					<div class="card-body">

						<form action="login" method="post">
							<%
							String successMsg = (String) session.getAttribute("successMsg");
							if (successMsg != null) {
							%>

							<div class="alert alert-success text-center">
								<%=successMsg%>
							</div>

							<%
							session.removeAttribute("successMsg");
							}
							%>


							<%
							String errorMsg = (String) session.getAttribute("errorMsg");
							if (errorMsg != null) {
							%>

							<div class="alert alert-danger text-center">
								<%=errorMsg%>
							</div>

							<%
							session.removeAttribute("errorMsg");
							}
							%>

							<%
							String logoutMsg = (String) session.getAttribute("logoutMsg");
							if (logoutMsg != null) {
							%>

							<div class="alert alert-danger text-center">
								<%=logoutMsg%>
							</div>

							<%
							session.removeAttribute("logoutMsg");
							}
							%>

							<div class="mb-3">
								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control"
									placeholder="Enter your email" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control"
									placeholder="Enter password" required>
							</div>

							<div class="d-grid">
								<button class="btn btn-success">Login</button>
							</div>

						</form>

					</div>

					<div class="card-footer text-center">
						Don't have an account? <a href="register.jsp">Register</a>
					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>