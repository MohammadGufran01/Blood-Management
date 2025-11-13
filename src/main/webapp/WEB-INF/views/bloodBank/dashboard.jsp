<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  body {
    background-color: #f0f2f5;
  }
  /* Sidebar */
  .sidebar {
    position: fixed;
    top: 65px;
    left: 0;
    height: calc(100% - 55px);
    width: 240px;
    background-color: #ffffff;
    padding-top: 20px;
    box-shadow: 2px 0 5px rgba(0,0,0,0.1);
    z-index: 1000;
    transition: transform 0.3s ease-in-out;
  }
  .sidebar .nav-link {
    color: #71816d;
    font-weight: 500;
    padding: 12px 20px;
  }
  .sidebar .nav-link:hover {
    background-color: #f8f9fa;
    color: #4b5548;
  }
  .main-content {
    margin-left: 240px;
    padding: 30px;
    transition: margin-left 0.3s ease-in-out;
  }
  /* Dashboard cards */
  .dashboard-card {
    background-color: #f8f9fa;
    border: none;
    border-radius: 10px;
    height: 100%;
  }
  .btn-bloodify {
    background-color: #71816d;
    color: #fff;
    border: none;
  }
  .btn-bloodify:hover {
    background-color: #5d6859;
    color: #fff;
  }
  /* Mobile responsive */
  @media (max-width: 768px) {
    .sidebar {
      transform: translateX(-100%);
      position: fixed;
    }
    .sidebar.active {
      transform: translateX(0);
    }
    .main-content {
      margin-left: 0;
    }
    .menu-toggle {
      display: inline-block;
      cursor: pointer;
      color: #71816d;
      font-size: 24px;
      margin: 10px;
    }
  }
  .menu-toggle {
    display: none;
  }
</style>

<div class="d-flex">

  <!-- Sidebar -->
  <div class="sidebar" id="sidebar">
    <h4 class="text-center mb-4" style="color:#71816d;">Bloodify</h4>
    <nav class="nav flex-column">
      <!-- NEW: Fill Your Details Link -->
      <a class="nav-link" href="<c:url value='/bloodBank/form'/>"><i class="fas fa-edit me-2"></i> Fill Your Details</a>

      <a class="nav-link active" href="#dashboard-section"><i class="fas fa-home me-2"></i> Dashboard</a>
      <a class="nav-link" href="<c:url value='/bloodBank/recipeintAndDonor'/>"><i class="fas fa-users me-2"></i> Donors & Recipients</a>
      <a class="nav-link" href="/recipient/recipientForm"><i class="fas fa-hospital me-2"></i> Request for Patient</a>
      <a class="nav-link" href="#blood-bank-section"><i class="fas fa-hospital me-2"></i> Blood Banks</a>
      <a class="nav-link" href="<c:url value='/logout'/>"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
    </nav>
  </div>

  <!-- Main Content -->
  <div class="main-content flex-grow-1">
    <!-- Mobile Menu Toggle -->
    <span class="menu-toggle" onclick="toggleSidebar()"><i class="fas fa-bars"></i></span>

    <!-- Dashboard Section -->
    <section id="dashboard-section" class="my-5">
      <div class="row g-4">
        <!-- Blood Bank Card -->
        <div class="col-md-4 col-12">
          <div class="card dashboard-card text-center shadow-sm p-4">
            <h2>${btotalBloodBank}</h2>
            <p>Total Blood Banks</p>
            <a href="#blood-bank-section" class="btn btn-bloodify btn-sm">View</a>
          </div>
        </div>
        <!-- Donor Card -->
        <div class="col-md-4 col-12">
          <div class="card dashboard-card text-center shadow-sm p-4">
            <h2>${bDonorCount}</h2>
            <p>Total Donors</p>
            <a href="<c:url value='/donor/list'/>" class="btn btn-bloodify btn-sm">View</a>
          </div>
        </div>
        <!-- Hospital Card -->
        <div class="col-md-4 col-12">
          <div class="card dashboard-card text-center shadow-sm p-4">
            <h2>${bHospitalCount}</h2>
            <p>Total Hospitals</p>
            <a href="<c:url value='/hospital/list'/>" class="btn btn-bloodify btn-sm">View</a>
          </div>
        </div>
      </div>
    </section>
  </div>
</div>

<script>
  function toggleSidebar() {
    document.getElementById("sidebar").classList.toggle("active");
  }
</script>

<%@ include file="../common/footer.jsp" %>
