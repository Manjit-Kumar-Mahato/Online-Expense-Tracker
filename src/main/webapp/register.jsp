<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Tracker - Register</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f5f7fa;
}

.register-card {
	border-radius: 10px;
}
</style>

<%@ include file="components/all_css.jsp"%>


</head>
<body>

	<%@ include file="components/navbar.jsp"%>


	<div class="container">

		<div class="row justify-content-center align-items-center vh-100">

			<div class="col-md-6">

				<div class="card shadow register-card">

					<div class="card-header text-center bg-dark text-white">
						<h4>Create Account</h4>
					</div>

					<div class="card-body">

						<form action="register" method="post">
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

							<div class="mb-3">
								<label class="form-label">Full Name</label> <input type="text"
									name="name" class="form-control" placeholder="Enter your name"
									required>
							</div>

							<div class="mb-3">
								<label class="form-label">Email</label> <input type="email"
									name="email" class="form-control" placeholder="Enter email"
									required>
							</div>

							<div class="mb-3">
								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control"
									placeholder="Create password" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Confirm Password</label> <input
									type="password" name="confirm_password" class="form-control"
									placeholder="Confirm password" required>
							</div>

							<div class="d-grid">
								<button class="btn btn-success">Register</button>
							</div>

						</form>

					</div>

					<div class="card-footer text-center">
						Already have an account? <a href="login.jsp">Login</a>
					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>