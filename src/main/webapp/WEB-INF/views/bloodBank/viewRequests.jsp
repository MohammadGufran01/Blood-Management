<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <h2 class="text-center mb-4">Donation Requests for ${centerName}</h2>

    <c:if test="${empty requests}">
        <p class="text-center text-muted">No donation requests yet.</p>
    </c:if>

    <c:forEach items="${requests}" var="req">
        <div class="card mb-3 p-3">
            <h5>Donor: ${req.donor.user.name}</h5>
            <p>Units: ${req.units} | Blood Group: ${req.bloodGroup}</p>
            <p>Preferred Date: ${req.preferredDate}</p>
        </div>
    </c:forEach>
</div>

<%@ include file="../common/footer.jsp" %>
