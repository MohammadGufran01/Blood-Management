<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<div class="container my-5">

    <div class="text-center mb-4">
        <h1 class="fw-bold" style="color:#71816d;">Hospitals & Blood Banks</h1>
        <p class="lead">Browse available centers. Click to request/donate.</p>
    </div>

	<!-- Hospitals -->
	<h3 style="color:#71816d;">Hospitals</h3>
	<div class="list-group mb-5">
	    <c:forEach items="${hospitals}" var="h">
	        <div class="list-group-item d-flex justify-content-between align-items-center">
	            <div>
	                <h5 class="fw-bold text-primary">${h.user.name}</h5>
	                <small>${h.address} | ${h.hospitalType} | <br>${h.user.contactNo}</small>
	            </div>
	            <a href="<c:url value='/donor/donationForm?hospitalId=${h.id}'/>"
	               class="btn btn-sm btn-outline-primary d-flex align-items-center justify-content-center px-3"
	               style="height: 36px; white-space: nowrap;">
	               Request / Donate
	            </a>
	        </div>
	    </c:forEach>
	</div>


	<!-- Blood Banks -->
	<h3 style="color:#71816d;">Blood Banks</h3>
	<div class="list-group">
	    <c:forEach items="${bloodBanks}" var="b">
	        <div class="list-group-item d-flex justify-content-between align-items-center">
	            <div>
	                <h5 class="fw-bold text-danger">${b.user.name}</h5>
	                <small>${b.address} | Capacity: ${b.capacity} units</small>
	            </div>

	            <a href="<c:url value='/donor/donationForm?bloodBankId=${b.id}'/>"
	               class="btn btn-sm btn-outline-danger d-flex align-items-center justify-content-center px-3"
	               style="height: 36px; white-space: nowrap;">
	               Request / Donate
	            </a>
	        </div>
	    </c:forEach>
	</div>


</div>

<%@ include file="../common/footer.jsp" %>
