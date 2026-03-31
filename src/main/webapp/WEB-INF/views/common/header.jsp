<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>LifeLinks</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            font-family: "Poppins", sans-serif;
            margin: 0;
            padding: 0;
            background: var(--bg-color);
            color: var(--text-color);
            transition: all 0.3s ease-in-out;
        }

        /* Light & Dark Mode */
        :root {
            --bg-color: #ffffff;
            --text-color: #222;
            --card-bg: #ffffff;
        }
        .dark-mode {
            --bg-color: #1c1c1c;
            --text-color: #eaeaea;
            --card-bg: #2c2c2c;
        }

        /* Navbar */
        .navbar {
            background: var(--card-bg);
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        .navbar-brand img {
            height: 42px;
            object-fit: contain;
        }

        /* Avatar Circle */
        .avatar-circle {
            width: 38px;
            height: 38px;
            background: #dc3545;
            color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 15px;
        }

        /* Notification Dot */
        .notif-dot {
            width: 8px;
            height: 8px;
            background: red;
            border-radius: 50%;
            position: absolute;
            top: 5px;
            right: 3px;
        }

        /* Cards */
        .card {
            background: var(--card-bg);
            border: none;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.07);
        }

        /* Offcanvas Smooth */
        .offcanvas-end {
            transition: transform 0.45s ease-in-out;
        }
    </style>
</head>
<body>

<!-- NAVBAR START -->
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">

        <a class="navbar-brand fw-bold" href="<c:url value='/home' />">
            <img src="<c:url value='/images/logo.png'/>" />
        </a>

        <!-- Toggler -->
        <button class="navbar-toggler" data-bs-toggle="offcanvas" data-bs-target="#mobileMenu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse d-none d-lg-block">
			<ul class="navbar-nav ms-auto align-items-center gap-3">

			    <!-- For ALL roles (logged-in users) -->
			    <li class="nav-item"><a href="/home" class="nav-link">Home</a></li>

			    <!-- DONOR -->
			    <c:if test="${sessionScope.user.role == 'ROLE_DONOR'}">
			        <li class="nav-item"><a href="/donor/bloodBankAndHospitalList" class="nav-link">Donate</a></li>
			        <li class="nav-item"><a href="/recipient/recipientForm" class="nav-link">Request</a></li>
			    </c:if>

			    <!-- RECIPIENT -->
			    <c:if test="${sessionScope.user.role == 'ROLE_RECIPIENT'}">
			        <li class="nav-item"><a href="/recipient/recipientForm" class="nav-link">Request</a></li>
			    </c:if>

			    <!-- BLOOD BANK -->
			    <c:if test="${sessionScope.user.role == 'ROLE_BLOODBANK'}">
			        <li class="nav-item"><a href="/bloodBank/dashboardOrg" class="nav-link">Blood Bank Dashboard</a></li>
			    </c:if>

			    <!-- HOSPITAL -->
			    <c:if test="${sessionScope.user.role == 'ROLE_HOSPITAL'}">
			        <li class="nav-item"><a href="/hospital/dashboardOrg" class="nav-link">Hospital Dashboard</a></li>
			    </c:if>

			    <!-- ADMIN (full access) -->
			    <c:if test="${sessionScope.user.role == 'ROLE_ADMIN'}">
			        <li class="nav-item"><a href="/donor/bloodBankAndHospitalList" class="nav-link">Donate</a></li>
			        <li class="nav-item"><a href="/recipient/recipientForm" class="nav-link">Request</a></li>
			        <li class="nav-item"><a href="/bloodBank/dashboardOrg" class="nav-link">Blood Banks</a></li>
			        <li class="nav-item"><a href="/hospital/dashboardOrg" class="nav-link">Hospitals</a></li>
			    </c:if>

			    <!-- Avatar & Logout (for logged in users) -->
			    <c:if test="${not empty sessionScope.user}">
			        <li class="nav-item dropdown" >
			            <a class="nav-link" href="#" data-bs-toggle="dropdown" style="border:2px solid black; border-radius:50%; margin:0; padding:3px;">
			                <div class="avatar-circle" id="avatarInitials"></div>
			            </a>
			            <ul class="dropdown-menu dropdown-menu-end">
			                <li><a class="dropdown-item" href="/profile">Profile</a></li>
			                <li><hr/></li>
			                <li><a class="dropdown-item text-danger" href="/logout">Logout</a></li>
			            </ul>
			        </li>
			    </c:if>

			    <!-- If Not Logged In -->
			    <c:if test="${empty sessionScope.user}">
			        <li class="nav-item"><a class="nav-link" href="/auth/loginForm">Login</a></li>
			    </c:if>

			</ul>
        </div>
    </div>
</nav>
<!-- NAVBAR END -->

<!-- MOBILE OFFCANVAS -->
<div class="offcanvas offcanvas-end" tabindex="-1" id="mobileMenu">
    <div class="offcanvas-header bg-danger text-white">
        <h5>LifeLinks</h5>
        <button class="btn-close btn-close-white" data-bs-dismiss="offcanvas"></button>
    </div>
    <div class="offcanvas-body">
        <ul class="navbar-nav gap-2">
            <li><a class="nav-link" href="/home">Home</a></li>
            <li><a href="/donor/bloodBankAndHospitalList" class="nav-link">Donate</a></li>
            <li><a href="/recipient/recipientForm" class="nav-link">Request</a></li>
            <li><a href="/bloodBank/dashboardOrg" class="nav-link">Blood Banks</a></li>
            <li><a href="/hospital/dashboardOrg" class="nav-link">Hospitals</a></li>

            <c:if test="${not empty sessionScope.user}">
                <li><a href="/profile" class="nav-link">Profile</a></li>
                <li><a href="/logout" class="nav-link text-danger">Logout</a></li>
            </c:if>
            <c:if test="${empty sessionScope.user}">
                <li><a href="/auth/loginForm" class="nav-link">Login</a></li>
            </c:if>

            <hr>
            <li><a class="nav-link" href="#">Notifications</a></li>
        </ul>
    </div>
</div>

<script>
    // Generate initials avatar
    const userName = "${sessionScope.user.name}";
    if (userName) {
        const initials = userName.split(" ").map(w => w.charAt(0).toUpperCase()).join("");
        document.getElementById("avatarInitials").innerText = initials;
    }

</script>

<!-- HOME PAGE CONTENT (RESPONSIVE AND CLEAN) -->
<div class="container mt-5">

