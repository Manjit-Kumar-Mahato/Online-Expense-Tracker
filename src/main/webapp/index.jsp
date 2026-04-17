<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Tracker</title>

<%@ include file="components/all_css.jsp"%>

<style>
.carousel-img {
	height: 550px;
	object-fit: cover;
}

.carousel-caption {
	background: rgba(0, 0, 0, 0.55);
	padding: 25px;
	border-radius: 12px;
}

.hero-section {
	height: 70vh;
	background-color: #2b3574;
	background-image: linear-gradient(rgba(255, 255, 255, 0.05) 1px,
		transparent 1px), linear-gradient(90deg, rgba(255, 255, 255, 0.05) 1px,
		transparent 1px);
	background-size: 40px 40px;
	color: white;
}

.hero-title {
	font-size: 48px;
	font-weight: 700;
}

.hero-sub {
	font-size: 18px;
	opacity: 0.9;
}

.btn-try {
	display: inline-block;
	background-color: #ff5c3d !important;
	color: white !important;
	padding: 18px 55px;
	font-size: 18px;
	font-weight: 700;
	border-radius: 50px;
	text-decoration: none;
	letter-spacing: 1px;
	border: none;
	transition: all 0.3s ease;
}

.btn-try:hover {
	background-color: #ff4321 !important;
	color: white !important;
	transform: translateY(-3px);
	box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.3);
}

.contact-section {
	background: #000;
	color: white;
	padding: 60px 0;
}

.section-title {
	letter-spacing: 2px;
	font-weight: 600;
	color: white;
}

.title-line {
	border-color: #444;
}

.contact-icon {
	font-size: 22px;
	color: #ff5c3d;
}

.social-icons {
	display: flex;
	gap: 20px;
	justify-content: flex-end;
}

.social-icon {
	font-size: 32px; /* bigger icons */
	color: white;
	transition: 0.3s;
}

.social-icon:hover {
	color: #ff5c3d;
}

html{
scroll-behavior:smooth;
}

body{
padding-top:70px;
}
</style>

</head>

<body>

	<%@ include file="components/navbar.jsp"%>

	<!-- ================= CAROUSEL ================= -->

	<div id="carouselExampleIndicators" class="carousel slide"
		data-bs-ride="carousel">

		<div class="carousel-indicators">
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="0" class="active"></button>
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="1"></button>
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="2"></button>
		</div>

		<div class="carousel-inner">

			<div class="carousel-item active">
				<img src="img/1st.jpg" class="d-block w-100 carousel-img">

				<div class="carousel-caption d-none d-md-block">
					<h2>Track Your Expenses Easily</h2>
					<p>Manage your daily spending and stay financially organized.</p>
					<a href="register.jsp" class="btn btn-success">Get Started</a>
				</div>
			</div>

			<div class="carousel-item">
				<img src="img/2nd.jpg" class="d-block w-100 carousel-img">

				<div class="carousel-caption d-none d-md-block">
					<h2>Analyze Your Spending</h2>
					<p>Visualize where your money goes every month.</p>
					<a href="login.jsp" class="btn btn-primary">Login</a>
				</div>
			</div>

			<div class="carousel-item">
				<img src="img/4th.jpg" class="d-block w-100 carousel-img">

				<div class="carousel-caption d-none d-md-block">
					<h2>Take Control of Your Budget</h2>
					<p>Save more by tracking every transaction.</p>
					<a href="register.jsp" class="btn btn-warning">Create Account</a>
				</div>
			</div>

		</div>

		<button class="carousel-control-prev" type="button"
			data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
			<span class="carousel-control-prev-icon"></span>
		</button>

		<button class="carousel-control-next" type="button"
			data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
			<span class="carousel-control-next-icon"></span>
		</button>

	</div>


	<!-- ================= FEATURES ================= -->

	<section id="features" class="py-5 bg-light">

		<div class="container text-center">

			<h2 class="mb-5">Why Choose ExpenseTracker</h2>

			<div class="row">

				<div class="col-md-4">
					<div class="card shadow border-0 p-4">
						<i class="bi bi-wallet2 display-5 text-primary"></i>
						<h5 class="mt-3">Track Expenses</h5>
						<p>Record and monitor all your daily expenses in one place.</p>
					</div>
				</div>

				<div class="col-md-4">
					<div class="card shadow border-0 p-4">
						<i class="bi bi-bar-chart-line display-5 text-success"></i>
						<h5 class="mt-3">Analyze Spending</h5>
						<p>Visualize your spending patterns with detailed reports.</p>
					</div>
				</div>

				<div class="col-md-4">
					<div class="card shadow border-0 p-4">
						<i class="bi bi-shield-lock display-5 text-danger"></i>
						<h5 class="mt-3">Secure Data</h5>
						<p>Your financial data is protected and stored securely.</p>
					</div>
				</div>

			</div>

		</div>

	</section>

	<!-- ================= HERO SECTION ================= -->

	<section
		class="hero-section d-flex align-items-center justify-content-center text-center">

		<div class="container">

			<h1 class="hero-title">
				Expense tracking software that <br> empowers you
			</h1>

			<p class="hero-sub mt-3">Track, analyze and control your daily
				spending easily.</p>

			<div class="mt-4">

				<a href="register.jsp" class="btn btn-lg btn-try"> TRY IT NOW
					FOR FREE </a>

			</div>

		</div>

	</section>



	<section id="contact" class="contact-section py-5">

		<div class="container">

			<div class="row">

				<!-- Contact Section -->
				<div class="col-md-6">

					<h5 class="section-title">CONTACT US ON</h5>
					<hr class="title-line">

					<div class="contact-item d-flex align-items-center mt-4">

						<div class="contact-icon">
							<i class="bi bi-telephone"></i>
						</div>

						<div class="ms-3">
							<h6 class="mb-1">Monday-Friday</h6>
							<p class="mb-0">Toll Free - 76756#####</p>
						</div>

					</div>


					<div class="contact-item d-flex align-items-center mt-4">

						<div class="contact-icon">
							<i class="bi bi-envelope"></i>
						</div>

						<div class="ms-3">
							<h6 class="mb-1">Email Us</h6>
							<p class="mb-0">manjit19102004@gmail.com</p>
						</div>

					</div>

				</div>


				<!-- Follow Section -->
				<div class="col-md-6 text-md-end mt-4 mt-md-0">

					<h5 class="section-title">FOLLOW US ON :</h5>

					<div class="social-icons mt-4">

						<a href="#" class="social-icon"> <i class="bi bi-instagram"></i>
						</a> <a href="#" class="social-icon"> <i class="bi bi-linkedin"></i>
						</a>

					</div>

				</div>

			</div>

		</div>

	</section>



</body>
</html>