<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="row justify-content-center">
  <div class="col-md-6">
    <div class="card p-4 shadow-lg rounded">
      <h3 class="text-center mb-4">User Registration</h3>

      <form action="/auth/registration" method="post">
        
        <!-- Full Name -->
        <div class="mb-3">
          <label class="form-label">Full Name (According to your Role)</label>
          <input type="text" class="form-control" name="name" required>
        </div>

        <!-- Email -->
        <div class="mb-3">
          <label class="form-label">Email</label>
          <input type="email" class="form-control" name="email" required>
        </div>

        <!-- Password -->
        <div class="mb-3">
          <label class="form-label">Password</label>
          <input type="password" class="form-control" name="password" required>
        </div>

        <!-- Contact Number -->
        <div class="mb-3">
          <label class="form-label">Contact No</label>
          <input type="text" class="form-control" name="contactNo">
        </div>

        <!-- City -->
        <div class="mb-3">
          <label class="form-label">City</label>
          <input type="text" class="form-control" name="city">
        </div>

        <!-- Role -->
        <div class="mb-3">
          <label class="form-label">Role</label>
          <select class="form-select" name="role" required>
            <option value="">-- Select Role --</option>
            <option value="ROLE_USER">User</option>
            <option value="ROLE_DONOR">Donor</option>
            <option value="ROLE_RECIPIENT">Recipient</option>
            <option value="ROLE_HOSPITAL">Hospital</option>
            <option value="ROLE_BLOODBANK">Blood Bank</option>
          </select>
        </div>

        <!-- Enabled -->
        <div class="mb-3 form-check">
          <input type="checkbox" class="form-check-input" name="enabled" checked>
          <label class="form-check-label">Enabled</label>
        </div>

        <!-- Created At (hidden, backend will set final value) -->
        <input type="hidden" name="createdAt" value="<%= java.time.LocalDate.now() %>">

        <!-- Submit -->
        <button type="submit" class="btn btn-bloodify w-100">Register</button>
      </form>
    </div>
  </div>
</div>

<%@ include file="../common/footer.jsp" %>
