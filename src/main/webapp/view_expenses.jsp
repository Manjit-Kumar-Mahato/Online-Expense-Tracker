<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.entity.Expense,com.entity.User"%>

<%
User user2 = (User) session.getAttribute("loginUser");

if (user2 == null) {
	response.sendRedirect("login.jsp");
	return;
}

List<Expense> list = (List<Expense>) request.getAttribute("expenses");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>View Expenses</title>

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
</style>

</head>

<body>

	<%@include file="components/navbar2.jsp"%>

	<div class="container">

		<h3 class="mb-4">All Expenses</h3>

		<!-- SEARCH FILTER -->

		<form action="viewExpenses" method="get" class="row g-3 mb-3">

			<div class="col-md-3">

				<input type="text" name="title" class="form-control"
					placeholder="Search Title">

			</div>

			<div class="col-md-3">

				<select name="category" class="form-control">

					<option value="">All Categories</option>
					<option>Food</option>
					<option>Transport</option>
					<option>Bills</option>
					<option>Shopping</option>
					<option>Entertainment</option>

				</select>

			</div>

			<div class="col-md-3">

				<input type="date" name="date" class="form-control">

			</div>

			<div class="col-md-3">

				<button class="btn btn-primary">

					<i class="bi bi-search"></i> Filter

				</button>

				<a href="viewExpenses" class="btn btn-secondary"> Reset </a>

			</div>

		</form>


		<div class="card shadow">

			<div class="card-body">

				<table class="table table-bordered table-striped">

					<thead class="table-dark">

						<tr>

							<th>Title</th>
							<th>Category</th>
							<th>Amount</th>
							<th>Date</th>
							<th>Description</th>
							<th>Action</th>

						</tr>

					</thead>

					<tbody>

						<%
						if (list != null) {
							for (Expense e : list) {
						%>

						<tr>

							<td><%=e.getTitle()%></td>

							<td><%=e.getCategory()%></td>

							<td>&#8377;<%=e.getAmount()%></td>

							<td><%=e.getDate()%></td>

							<td><%=e.getDescription()%></td>

							<td><a href="editExpense?id=<%=e.getId()%>"
								class="btn btn-sm btn-primary"> <i class="bi bi-pencil"></i>

							</a> <a href="deleteExpense?id=<%=e.getId()%>"
								class="btn btn-sm btn-danger"
								onclick="return confirm('Delete this expense?')"> <i
									class="bi bi-trash"></i>

							</a></td>

						</tr>

						<%
						}
						}
						%>

					</tbody>

				</table>

			</div>

		</div>

	</div>

</body>

</html>