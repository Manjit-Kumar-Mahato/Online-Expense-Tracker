<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.*,com.entity.User,com.entity.Expense,org.hibernate.*,org.hibernate.query.Query,com.db.HibernateUtil"%>

<%
User user2 = (User) session.getAttribute("loginUser");

if (user2 == null) {
	response.sendRedirect("login.jsp");
	return;
}

Session s = HibernateUtil.getSessionFactory().openSession();

/* Total Expense */
Query<Double> q1 = s.createQuery("select sum(e.amount) from Expense e where e.user.id=:uid", Double.class);
q1.setParameter("uid", user2.getId());
Double totalExpense = q1.uniqueResult();
if (totalExpense == null)
	totalExpense = 0.0;

/* Transaction count */
Query<Long> q2 = s.createQuery("select count(e.id) from Expense e where e.user.id=:uid", Long.class);
q2.setParameter("uid", user2.getId());
Long totalTransactions = q2.uniqueResult();

/* Recent expenses */
Query<Expense> q3 = s.createQuery("from Expense e where e.user.id=:uid order by e.date desc", Expense.class);
q3.setParameter("uid", user2.getId());
q3.setMaxResults(5);
List<Expense> list = q3.list();

/* Category report for chart */
Query<Object[]> q4 = s.createQuery(
		"select e.category, sum(e.amount) from Expense e where e.user.id=:uid group by e.category", Object[].class);
q4.setParameter("uid", user2.getId());
List<Object[]> chartData = q4.list();

s.close();
%>

<!DOCTYPE html>
<html>
<head>

<title>Dashboard - Expense Tracker</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
body {
	background: #f4f6f9;
	padding-top: 70px;
}

.card {
	border-radius: 10px;
}

.dashboard-icon {
	font-size: 28px;
}
</style>

</head>

<body>

	<%@include file="components/navbar2.jsp"%>

	<div class="container">

		<h3 class="mb-4">Dashboard</h3>

		<!-- SUMMARY CARDS -->

		<div class="row g-3">

			<div class="col-md-3">
				<div class="card text-white bg-danger shadow">
					<div class="card-body d-flex justify-content-between">
						<div>
							<h6>Total Expense</h6>
							<h4>
								₹<%=totalExpense%></h4>
						</div>
						<i class="bi bi-wallet2 dashboard-icon"></i>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card text-white bg-primary shadow">
					<div class="card-body d-flex justify-content-between">
						<div>
							<h6>Total Transactions</h6>
							<h4><%=totalTransactions%></h4>
						</div>
						<i class="bi bi-receipt dashboard-icon"></i>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card text-white bg-success shadow">
					<div class="card-body d-flex justify-content-between">
						<div>
							<h6>Avg Expense</h6>
							<h4>
								<%=totalTransactions > 0 ? String.format("%.2f", totalExpense / totalTransactions) : "0.00"%>
							</h4>
						</div>
						<i class="bi bi-graph-up dashboard-icon"></i>
					</div>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card text-white bg-dark shadow">
					<div class="card-body d-flex justify-content-between">
						<div>
							<h6>Top Category</h6>
							<h4>Auto</h4>
						</div>
						<i class="bi bi-star dashboard-icon"></i>
					</div>
				</div>
			</div>

		</div>


		<!-- CHART -->

		<div class="card mt-4 shadow">

			<div class="card-header">
				<h5>Expense by Category</h5>
			</div>

			<div class="card-body">

				<canvas id="expenseChart"></canvas>

			</div>

		</div>


		<!-- RECENT EXPENSES -->

		<div class="card mt-4 shadow">

			<div class="card-header">
				<h5>Recent Expenses</h5>
			</div>

			<div class="card-body">

				<table class="table table-bordered table-striped">

					<thead class="table-dark">

						<tr>

							<th>Date</th>
							<th>Title</th>
							<th>Category</th>
							<th>Amount</th>

						</tr>

					</thead>

					<tbody>

						<%
						for (Expense e : list) {
						%>

						<tr>

							<td><%=e.getDate()%></td>
							<td><%=e.getTitle()%></td>
							<td><%=e.getCategory()%></td>
							<td>₹<%=e.getAmount()%></td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>

		</div>

	</div>


	<script>

const labels = [

<%for (Object[] row : chartData) {%>
"<%=row[0]%>",
<%}%>

];

const data = [

<%for (Object[] row : chartData) {%>
<%=row[1]%>,
<%}%>

];

new Chart(document.getElementById("expenseChart"),{

type:"pie",

data:{
labels:labels,
datasets:[{
data:data
}]
}

});

</script>

</body>
</html>