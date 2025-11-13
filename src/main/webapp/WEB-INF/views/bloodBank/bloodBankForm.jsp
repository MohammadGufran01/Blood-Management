<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
  <div class="card shadow-sm border-0 p-4" style="background-color: #ffffff; border-radius: 12px;">
    <h2 class="text-center mb-4 text-dark">Blood Bank Registration</h2>

    <form action="<c:url value='/bloodBank/saveDetails'/>" method="post">
      <!-- License / Registration Number -->
      <div class="mb-3">
        <label for="license" class="form-label">License / Registration Number</label>
        <input type="text" class="form-control" id="license" name="licenseNumber" required>
      </div>

      <!-- Full Address -->
      <div class="mb-3">
        <label for="address" class="form-label">Full Address</label>
        <textarea class="form-control" id="address" name="address" rows="3" required></textarea>
      </div>

      <!-- Capacity -->
      <div class="mb-3">
        <label for="capacity" class="form-label">Storage Capacity (Units)</label>
        <input type="number" class="form-control" id="capacity" name="capacity" min="50" required>
      </div>

      <!-- Facilities -->
      <div class="mb-3">
        <label class="form-label">Available Facilities</label><br>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="checkbox" name="facilities" value="PlasmaStorage">
          <label class="form-check-label">Plasma Storage</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="checkbox" name="facilities" value="PlateletStorage">
          <label class="form-check-label">Platelet Storage</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="checkbox" name="facilities" value="24x7Service">
          <label class="form-check-label">24x7 Service</label>
        </div>
      </div>

      <!-- Consent -->
      <div class="mb-3 form-check">
        <input type="checkbox" class="form-check-input" id="consent" name="consent" required>
        <label class="form-check-label" for="consent">
          I confirm that the above details are correct and authorized.
        </label>
      </div>

      <!-- Submit -->
      <div class="text-center">
        <button type="submit" class="btn btn-danger px-4 py-2 rounded-pill">Register Blood Bank</button>
      </div>
    </form>
  </div>
</div>

<%@ include file="../common/footer.jsp" %>
