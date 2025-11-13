<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="row justify-content-center">
  <div class="col-md-5">
    <div class="card p-4">
      <h3 class="text-center mb-4">Login</h3>
	  <form action="<c:url value='/auth/login' />" method="post">
        <div class="mb-3">
          <label class="form-label">Email</label>
          <input type="email" class="form-control" name="email" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Password</label>
          <input type="password" class="form-control" name="password" required>
        </div>
        <button type="submit" class="btn btn-bloodify w-100">Login</button>
        <p class="text-center mt-3">Don not have an account? 
          <a href="<c:url value='/auth/register'/>">Register</a>
        </p>
      </form>
    </div>
  </div>
</div>

<%@ include file="../common/footer.jsp" %>
