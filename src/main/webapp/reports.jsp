<%@ page import="java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Expense Reports</title>
<style>
body {
	padding-top: 70px;
}
</style>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

</head>

<body>

	<!-- Navbar -->
	<%@include file="components/navbar2.jsp"%>

	<div class="container mt-4">

		<h2 class="text-center mb-4">Expense Reports</h2>

		<%
		List<Object[]> report = (List<Object[]>) request.getAttribute("report");
		List<Object[]> monthly = (List<Object[]>) request.getAttribute("monthly");
		%>

		<!-- ================= CATEGORY REPORT ================= -->

		<div class="card mb-4 shadow">

			<div class="card-header bg-dark text-white">
				<h5 class="mb-0">Category Wise Expense</h5>
			</div>

			<div class="card-body">

				<table class="table table-bordered table-striped text-center">

					<thead class="table-dark">
						<tr>
							<th>Category</th>
							<th>Total Expense</th>
						</tr>
					</thead>

					<tbody>

						<%
						double total = 0;

						if (report != null) {
							for (Object[] row : report) {

								double amount = Double.parseDouble(row[1].toString());
								total += amount;
						%>

						<tr>
							<td><%=row[0]%></td>
							<td>₹ <%=amount%></td>
						</tr>

						<%
						}
						}
						%>

						<tr class="table-success fw-bold">
							<td>Total</td>
							<td>₹ <%=total%></td>
						</tr>

					</tbody>

				</table>

			</div>
		</div>


		<!-- ================= MONTHLY REPORT ================= -->

		<div class="card mb-4 shadow">

			<div class="card-header bg-primary text-white">
				<h5 class="mb-0">Monthly Expense</h5>
			</div>

			<div class="card-body">

				<table class="table table-bordered table-striped text-center">

					<thead class="table-dark">
						<tr>
							<th>Month</th>
							<th>Total Expense</th>
						</tr>
					</thead>

					<tbody>

						<%
						if (monthly != null) {
							for (Object[] row : monthly) {
						%>

						<tr>
							<td><%=row[0]%></td>
							<td>₹ <%=row[1]%></td>
						</tr>

						<%
						}
						}
						%>

					</tbody>

				</table>

			</div>
		</div>


		<!-- ================= CHARTS ================= -->

		<div class="row">

			<div class="col-md-6">

				<div class="card shadow">
					<div class="card-header bg-dark text-white">Category Expense
						Chart</div>

					<div class="card-body">
						<canvas id="categoryChart"></canvas>
					</div>

				</div>

			</div>


			<div class="col-md-6">

				<div class="card shadow">
					<div class="card-header bg-dark text-white">Monthly Expense
						Chart</div>

					<div class="card-body">
						<canvas id="monthlyChart"></canvas>
					</div>

				</div>

			</div>

		</div>

	</div>


	<script>

// ================= CATEGORY CHART =================

const categoryLabels = [
<%if (report != null) {
	for (Object[] row : report) {%>
"<%=row[0]%>",
<%}
}%>
];

const categoryData = [
<%if (report != null) {
	for (Object[] row : report) {%>
<%=row[1]%>,
<%}
}%>
];

new Chart(document.getElementById("categoryChart"), {

type: "pie",

data: {
labels: categoryLabels,
datasets: [{
data: categoryData
}]
}

});


// ================= MONTHLY CHART =================

const monthLabels = [
<%if (monthly != null) {
	for (Object[] row : monthly) {%>
"<%=row[0]%>",
<%}
}%>
];

const monthData = [
<%if (monthly != null) {
	for (Object[] row : monthly) {%>
<%=row[1]%>,
<%}
}%>
];

new Chart(document.getElementById("monthlyChart"), {

type: "bar",

data: {
labels: monthLabels,
datasets: [{
label: "Monthly Expense",
data: monthData
}]
}

});

</script>

</body>
</html>