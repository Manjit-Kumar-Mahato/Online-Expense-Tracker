<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.entity.User"%>

<%
User user2 = (User) session.getAttribute("loginUser");

if (user2 == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Expense</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>
body {
	background: #f4f6f9;
	padding-top: 70px;
}

.card {
	border-radius: 12px;
}
</style>

</head>
<body>

	<!-- Navbar -->
	<%@ include file="components/navbar2.jsp"%>

	<div class="container mt-5">

		<div class="row justify-content-center">

			<div class="col-md-6">

				<div class="card shadow">

					<div class="card-header bg-dark text-white text-center">
						<h4>
							<i class="bi bi-plus-circle"></i> Add Expense
						</h4>
					</div>

					<div class="card-body">

						<form action="addExpense" method="post">

							<div class="mb-3">
								<label class="form-label">Expense Title</label> <input
									type="text" name="title" class="form-control"
									placeholder="Enter expense title" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Amount</label> <input type="number"
									name="amount" class="form-control" placeholder="Enter amount"
									required>
							</div>

							<div class="mb-3">
								<label class="form-label">Category</label> <select
									class="form-control" name="category">

									<option>Food</option>
									<option>Transport</option>
									<option>Shopping</option>
									<option>Bills</option>
									<option>Entertainment</option>
									<option>Other</option>

								</select>
							</div>

							<div class="mb-3">
								<label class="form-label">Date</label> <input type="date"
									name="date" class="form-control" required>
							</div>

							<div class="mb-3">
								<label class="form-label">Description</label>
								<textarea class="form-control" name="description" rows="3"></textarea>
							</div>

							<div class="d-grid">
								<button class="btn btn-success">
									<i class="bi bi-save"></i> Add Expense
								</button>
							</div>

						</form>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>
</html>