<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <h2 class="text-center mb-4">Status & Requirements</h2>

    <div class="row">
        <c:forEach var="entity" items="${statuses}">
            <div class="col-md-4 mb-4">
                <div class="card p-3 shadow-sm" style="border-radius: 12px; background-color: #fff;">
                    <!-- Role -->
                    <div class="mb-2">
                        <strong>Role:</strong> ${entity.user.role}
                    </div>
                    <!-- Name -->
                    <div class="mb-2">
                        <strong>Name:</strong> ${entity.user.name}
                    </div>
                    
                    <!-- Donor fields -->
                    <c:if test="${entity.user.role == 'ROLE_DONOR'}">
                        <div class="mb-2"><strong>Blood Group:</strong> ${entity.bloodGroup}</div>
                        <div class="mb-2"><strong>Units Donated:</strong> ${entity.units}</div>
                        <div class="mb-2"><strong>Status:</strong> ${entity.status}</div>
                    </c:if>

                    <!-- Recipient fields -->
                    <c:if test="${entity.user.role == 'ROLE_RECIPIENT'}">
                        <div class="mb-2"><strong>Required Blood:</strong> ${entity.bloodGroup}</div>
                        <div class="mb-2"><strong>Units Needed:</strong> ${entity.units}</div>
                        <div class="mb-2"><strong>Status:</strong> ${entity.status}</div>
                    </c:if>

                    <!-- Hospital fields -->
                    <c:if test="${entity.user.role == 'ROLE_HOSPITAL'}">
                        <div class="mb-2"><strong>Hospital Name:</strong> ${entity.name}</div>
                        <div class="mb-2"><strong>Blood Units Available:</strong> ${entity.units}</div>
                        <div class="mb-2"><strong>Status:</strong> ${entity.status}</div>
                    </c:if>

                    <!-- BloodBank fields -->
                    <c:if test="${entity.user.role == 'ROLE_BLOODBANK'}">
                        <div class="mb-2"><strong>BloodBank Name:</strong> ${entity.name}</div>
                        <div class="mb-2"><strong>Units Available:</strong> ${entity.units}</div>
                        <div class="mb-2"><strong>Status:</strong> ${entity.status}</div>
                    </c:if>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
