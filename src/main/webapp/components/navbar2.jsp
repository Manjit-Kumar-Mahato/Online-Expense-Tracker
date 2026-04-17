
<%@ page import="com.entity.User"%>

<%
User user = (User) session.getAttribute("loginUser");

if (user == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>



<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<nav
	class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm fixed-top">
	<div class="container">

		<!-- Brand -->
		<a class="navbar-brand fw-bold" href="index.jsp"> <i
			class="bi bi-wallet2"></i> ExpenseTracker
		</a>

		<!-- Mobile Toggle -->
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarNav">
			<span class="navbar-toggler-icon"></span>
		</button>

		<!-- Navbar Links -->
		<div class="collapse navbar-collapse" id="navbarNav">

			<ul class="navbar-nav me-auto">

				<li class="nav-item"><a class="nav-link active"
					href="dashboard.jsp"> <i class="bi bi-house"></i> Dashboard
				</a></li>

				<li class="nav-item"><a class="nav-link" href="add_expense.jsp">
						<i class="bi bi-plus-circle"></i> Add Expense
				</a></li>

				<li class="nav-item"><a class="nav-link" href="reports"> <i
						class="bi bi-bar-chart"></i> Reports
				</a></li>

				<li class="nav-item"><a class="nav-link" href="viewExpenses">
						<i class="bi bi-list"></i> View Expenses
				</a></li>

			</ul>

			<!-- Right Side -->
			<ul class="navbar-nav">

				<li class="nav-item"><span class="navbar-text text-white me-3">
						Welcome <%=user.getName()%>
				</span></li>

				<li class="nav-item"><a class="btn btn-danger ms-2"
					href="logout"> <i class="bi bi-box-arrow-right"></i> Logout
				</a></li>

			</ul>

		</div>
	</div>
</nav>