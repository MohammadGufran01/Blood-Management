<%@ include file="./common/header.jsp" %>

<!-- Hero Section -->
<div class="row align-items-center my-5">
  <div class="col-md-6">
    <h1 class="fw-bold" style="color:#71816d;">Welcome to LifeLink</h1>
    <p class="lead">Connecting donors, recipients, hospitals, and blood banks to save lives.</p>
    <div class="mt-4">
      <a href="<c:url value='/donor/bloodBankAndHospitalList'/>" class="btn btn-bloodify me-3">Donate Now</a>
      <a href="<c:url value='/recipient/recipientForm'/>" class="btn btn-outline-dark">Request Blood</a>
    </div>
  </div>
  <div class="col-md-6 text-center">
    <img src="<c:url value='${pageContext.request.contextPath}/images/blood_donation.jpg'/>" class="img-fluid" alt="Blood Donation">
  </div>
</div>

<!-- Quick Links Section -->
<div class="row text-center mt-5">
  <div class="col-md-4 mb-4">
    <div class="card p-4 h-100">
      <h4>Find Donors</h4>
      <p>Search available donors by city and blood group.</p>
      <a href="<c:url value='/donors'/>" class="btn btn-bloodify">Search</a>
    </div>
  </div>
  <div class="col-md-4 mb-4">
    <div class="card p-4 h-100">
      <h4>Hospitals</h4>
      <p>Browse hospitals registered with LifeLinks.</p>
      <a href="<c:url value='/hospitals'/>" class="btn btn-bloodify">View</a>
    </div>
  </div>
  <div class="col-md-4 mb-4">
    <div class="card p-4 h-100">
      <h4>Blood Banks</h4>
      <p>Check available stock in nearby blood banks.</p>
      <a href="<c:url value='/bloodbanks'/>" class="btn btn-bloodify">View</a>
    </div>
  </div>
</div>

<!-- About Blood Donation Section -->
<div class="row align-items-center my-5 bg-light p-4 rounded">
  <div class="col-md-6">
    <img src="<c:url value='${pageContext.request.contextPath}/images/blood_donation_matter.jpg'/>" class="img-fluid" alt="About Blood Donation">
  </div>
  <div class="col-md-6">
    <h2>Why Blood Donation Matters</h2>
    <p>Blood donation is a simple act that saves lives. Every donation can help multiple patients in need. Blood donors contribute to hospitals, emergencies, and life-saving treatments every day.</p>
    <ul>
      <li>Supports patients during surgeries</li>
      <li>Helps accident victims and emergencies</li>
      <li>Maintains blood supply in hospitals</li>
      <li>Encourages community health</li>
    </ul>
  </div>
</div>

<!-- Blood Donation Tips Section -->
<div class="row my-5">
  <h2 class="text-center mb-4">Tips for Donors</h2>
  <div class="col-md-4 mb-3">
    <div class="card p-3 h-100">
      <h5>Stay Hydrated</h5>
      <p>Drink plenty of water before and after donation to stay healthy.</p>
    </div>
  </div>
  <div class="col-md-4 mb-3">
    <div class="card p-3 h-100">
      <h5>Eat Well</h5>
      <p>Consume a healthy meal before donating blood to avoid dizziness.</p>
    </div>
  </div>
  <div class="col-md-4 mb-3">
    <div class="card p-3 h-100">
      <h5>Rest Properly</h5>
      <p>Get a good night’s sleep before donation for a safe experience.</p>
    </div>
  </div>
</div>

<!-- How It Works Section -->
<div class="row align-items-center my-5 bg-light p-4 rounded">
  <div class="col-md-6 order-md-2">
    <img src="<c:url value='${pageContext.request.contextPath}/images/blood_donation_work1.webp'/>" class="img-fluid" alt="How Blood Donation Works">
  </div>
  <div class="col-md-6 order-md-1">
    <h2>How Blood Donation Works</h2>
    <p>The process is simple, safe, and quick. Donors are guided through registration, screening, donation, and post-donation care.</p>
    <ol>
      <li>Register online or at the blood bank</li>
      <li>Health check and hemoglobin test</li>
      <li>Donation of blood (usually 10 to 15 minutes)</li>
      <li>Rest and refreshments after donation</li>
    </ol>
  </div>
</div>

<!-- Recent Notices / Updates Section -->
<div class="row my-5">
  <h2 class="text-center mb-4">Latest Notices</h2>
  <div class="col-md-4 mb-3">
    <div class="card p-3 h-100">
      <h5>Upcoming Blood Drive</h5>
      <p>Join our city-wide blood donation camp on 25th September at Central Hall.</p>
    </div>
  </div>
  <div class="col-md-4 mb-3">
    <div class="card p-3 h-100">
      <h5>Hospital Partnership</h5>
      <p>LifeLinks partners with City Hospital to maintain adequate blood supply.</p>
    </div>
  </div>
  <div class="col-md-4 mb-3">
    <div class="card p-3 h-100">
      <h5>New Donor Registration</h5>
      <p>Register online to become a verified blood donor and receive notifications.</p>
    </div>
  </div>
</div>

<%@ include file="./common/footer.jsp" %>
