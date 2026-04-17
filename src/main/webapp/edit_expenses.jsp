<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.entity.Expense,com.entity.User"%>

<%
User user2 = (User) session.getAttribute("loginUser");

if (user2 == null) {
	response.sendRedirect("login.jsp");
	return;
}

Expense e = (Expense) request.getAttribute("expense");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Expense</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>
body {
	background: #f4f6f9;
	padding-top: 70px;
}

.card {
	border-radius: 10px;
}
</style>

</head>

<body>

	<!-- Navbar -->
	<%@include file="components/navbar2.jsp"%>

	<div class="container">

		<div class="row justify-content-center">

			<div class="col-md-6">

				<div class="card shadow">

					<div class="card-header bg-dark text-white">
						<h5>Edit Expense</h5>
					</div>

					<div class="card-body">

						<form action="updateExpense" method="post">

							<input type="hidden" name="id" value="<%=e.getId()%>">

							<div class="mb-3">

								<label class="form-label">Title</label> <input type="text"
									name="title" class="form-control" value="<%=e.getTitle()%>"
									required>

							</div>


							<div class="mb-3">

								<label class="form-label">Category</label> <select
									name="category" class="form-control">

									<option <%=e.getCategory().equals("Food") ? "selected" : ""%>>Food</option>
									<option <%=e.getCategory().equals("Transport") ? "selected" : ""%>>Transport</option>
									<option <%=e.getCategory().equals("Bills") ? "selected" : ""%>>Bills</option>
									<option <%=e.getCategory().equals("Shopping") ? "selected" : ""%>>Shopping</option>
									<option
										<%=e.getCategory().equals("Entertainment") ? "selected" : ""%>>Entertainment</option>

								</select>

							</div>


							<div class="mb-3">

								<label class="form-label">Amount</label> <input type="number"
									step="0.01" name="amount" class="form-control"
									value="<%=e.getAmount()%>" required>

							</div>


							<div class="mb-3">

								<label class="form-label">Date</label> <input type="date"
									name="date" class="form-control"
									value="<%=new java.text.SimpleDateFormat("yyyy-MM-dd").format(e.getDate())%>">

							</div>


							<div class="mb-3">

								<label class="form-label">Description</label>

								<textarea name="description" class="form-control" rows="3"><%=e.getDescription()%></textarea>

							</div>


							<div class="text-center">

								<button type="submit" class="btn btn-primary">

									<i class="bi bi-save"></i> Update Expense

								</button>

								<a href="viewExpenses" class="btn btn-secondary"> Cancel </a>

							</div>

						</form>

					</div>

				</div>

			</div>

		</div>

	</div>

</body>

</html>