<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
	<head>
	   <meta charset="UTF-8">
	   <meta name="viewport" content="width=device-width, initial-scale=1.0">
	   <title>LifeLinks</title>

	   <link rel="stylesheet" href="<c:url value='/css/style.css' />">

	   <!-- Google Fonts -->
	   <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

	   <link
	       rel="stylesheet"
	       href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
	       integrity="sha512-yFz6+yQzFxC4IhDzYnhgVxMQcyVSRRLrTGzBvGxnQH7D8OqBkA5XYhKXJZMySWXvw1XK4uRfsV5jN9qCOjO7BQ=="
	       crossorigin="anonymous"
	       referrerpolicy="no-referrer"
	     />

	   <!-- Bootstrap CSS -->
	   <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

	   <!-- Bootstrap JS Bundle -->
	   <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	   
	    <style>
	       body {
	         display: flex;
	         flex-direction: column;
	         min-height: 100vh; /* Full height */
	       }
	       main {
	         flex: 1; /* Take available space */
	       }
		   .navbar-brand img {
		     height: 40px;   /* fixed height */
		     width: auto;    /* maintain aspect ratio */
		     object-fit: contain; /* prevents stretching */
		   }

	       .bloodify-footer {
	         background: #f8f9fa; /* optional */
	       }
		   /* Smooth offcanvas slide animation */
		   .offcanvas.offcanvas-end {
		     transition: transform 0.6s ease-in-out !important; /* smoother & slower */
		     background-color: #ffffff; /* match your site's light background */
		     color: #212529; /* default Bootstrap text color */
		   }

		   /* Offcanvas header (close button + title) */
		   .offcanvas-header {
		     background-color: #dc3545; /* your Bloodify/LifeLinks red */
		     color: #fff; /* white text for contrast */
		   }

		   /* Offcanvas body links */
		   .offcanvas-body .nav-link {
		     color: #212529;
		     transition: color 0.3s ease;
		   }

		   .offcanvas-body .nav-link:hover {
		     color: #dc3545; /* highlight red on hover */
		   }

		   /* Smooth backdrop fade */
		   .offcanvas-backdrop {
		     transition: opacity 0.6s ease-in-out !important;
		   }
		   	   
	     </style>
	   </head>
	   
	</head>

<body>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
	<c:if test="${not empty message}">
	  <div id="toastMessage" 
	       class="alert alert-${type != null ? type : 'info'} text-center position-fixed top-0 start-50 translate-middle-x mt-3 shadow"
	       style="z-index: 9999; min-width: 350px;">
	    ${message}
	  </div>
	</c:if>

	<nav class="navbar navbar-expand-lg navbar-light bloodify-navbar">
	  <div class="container">
		<a class="navbar-brand fw-bold" href="<c:url value='/home'/>"> 
		   <img src="<c:url value='/images/logo.png'/>" alt="Blood Donation Logo">
		</a>


	    <!-- Toggle Button (opens offcanvas) -->
	    <button class="navbar-toggler" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasNav"
	            aria-controls="offcanvasNav" aria-label="Toggle navigation">
	      <span class="navbar-toggler-icon"></span>
	    </button>

	    <!-- Normal menu (for large screens) -->
	    <div class="collapse navbar-collapse d-none d-lg-flex">
	      <ul class="navbar-nav ms-auto">
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/home'/>">Home</a></li>
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/donor/bloodBankAndHospitalList'/>">Donate</a></li>
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/recipient/recipientForm'/>">Request</a></li>
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/bloodBank/dashboardOrg'/>">Blood Banks</a></li>
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/hospital/dashboardOrg'/>">Hospitals</a></li>

	        <!-- Show Login if no user in session -->
	        <c:if test="${empty sessionScope.user}">
	          <li class="nav-item"><a class="nav-link" href="<c:url value='/auth/loginForm'/>">Login</a></li>
	        </c:if>

	        <!-- Show Profile + Logout if user exists -->
	        <c:if test="${not empty sessionScope.user}">
	          <li class="nav-item"><a class="nav-link" href="<c:url value='/profile'/>">Profile</a></li>
	          <li class="nav-item"><a class="nav-link text-danger" href="<c:url value='/logout'/>">Logout</a></li>
	        </c:if>
	      </ul>
	    </div>
	  </div>
	</nav>

	<!-- Offcanvas Sidebar for Mobile -->
	<div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasNav">
	  <div class="offcanvas-header">
	    <h5 class="offcanvas-title">LifeLinks</h5>
	    <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
	  </div>
	  <div class="offcanvas-body">
	    <ul class="navbar-nav">
	      <li class="nav-item"><a class="nav-link" href="<c:url value='/home'/>">Home</a></li>
	      <li class="nav-item"><a class="nav-link" href="<c:url value='/donor/bloodBankAndHospitalList'/>">Donate</a></li>
	      <li class="nav-item"><a class="nav-link" href="<c:url value='/recipient/recipientForm'/>">Request</a></li>
	      <li class="nav-item"><a class="nav-link" href="<c:url value='/bloodBank/dashboardOrg'/>">Blood Banks</a></li>
	      <li class="nav-item"><a class="nav-link" href="<c:url value='/hospital/dashboardOrg'/>">Hospitals</a></li>

	      <c:if test="${empty sessionScope.user}">
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/login'/>">Login</a></li>
	      </c:if>

	      <c:if test="${not empty sessionScope.user}">
	        <li class="nav-item"><a class="nav-link" href="<c:url value='/profile'/>">Profile</a></li>
	        <li class="nav-item"><a class="nav-link text-danger" href="<c:url value='/logout'/>">Logout</a></li>
	      </c:if>
	    </ul>
	  </div>
	</div>


   <!-- Main Container -->
   <main class="container mt-4">
