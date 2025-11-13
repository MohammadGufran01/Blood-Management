<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<div class="container my-5">

  <!-- Hospital Registration Form -->
  <div class="card border-0 p-4 shadow-sm" style="background-color: #fff; border-radius: 12px;">
    <h2 class="text-center mb-4 text-dark">Hospital Registration</h2>
    <form action="<c:url value='/hospital/saveDetails'/>" method="post">
      <div class="mb-3">
        <label for="license" class="form-label">Registration / License Number</label>
        <input type="text" class="form-control" id="license" name="licenseNumber" required>
      </div>
      <div class="mb-3">
        <label for="address" class="form-label">Full Address</label>
        <textarea class="form-control" id="address" name="address" rows="3" required></textarea>
      </div>
      <div class="mb-3">
        <label for="type" class="form-label">Hospital Type</label>
        <select class="form-select" id="type" name="hospitalType" required>
          <option value="">-- Select Type --</option>
          <option value="Government">Government</option>
          <option value="Private">Private</option>
          <option value="Charitable">Charitable</option>
        </select>
      </div>
      <div class="mb-3">
        <label for="beds" class="form-label">Number of Beds</label>
        <input type="number" class="form-control" id="beds" name="beds" min="10" required>
      </div>
      <div class="mb-3">
        <label class="form-label">Blood Bank Available?</label><br>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="bloodBankAvailable" value="Yes" required>
          <label class="form-check-label">Yes</label>
        </div>
        <div class="form-check form-check-inline">
          <input class="form-check-input" type="radio" name="bloodBankAvailable" value="No">
          <label class="form-check-label">No</label>
        </div>
      </div>
      <div class="text-center mt-4">
        <button type="submit" class="btn btn-bloodify px-5">Submit</button>
        <button type="reset" class="btn btn-secondary px-5">Reset</button>
      </div>
    </form>
  </div>

</div>

<%@ include file="../common/footer.jsp" %>
