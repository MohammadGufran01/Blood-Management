<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <div class="card p-4 shadow-sm" style="background-color: #fff; border-radius: 12px;">
        <h2 class="text-center mb-4" style="color:#71816d;">Profile</h2>

        <!-- Common User Details -->
        <div class="mb-3"><strong>Name:</strong> ${user.name}</div>
        <div class="mb-3"><strong>Email:</strong> ${user.email}</div>
        <div class="mb-3"><strong>Role:</strong> ${user.role}</div>
        <div class="mb-3"><strong>City:</strong> ${user.city}</div>

        <%-- Role-specific details --%>
        <c:choose>
            <%-- Donor Details can be added here if needed --%>

            <%-- Recipient Details --%>
            <c:when test="${user.role == 'ROLE_RECIPIENT'}">
                <div class="mb-3"><strong>Required Blood Group:</strong> ${recipientReq.bloodGroup}</div>
                <div class="mb-3"><strong>Units Needed:</strong> ${recipientReq.units}</div>
                <div class="mb-3">
                    <strong>Status:</strong>
                    <c:choose>
                        <c:when test="${recipientReq.status == 'PENDING'}">
                            <span class="badge bg-warning text-dark">Pending</span>
                        </c:when>
                        <c:when test="${recipientReq.status == 'APPROVED'}">
                            <span class="badge bg-success">Approved</span>
                        </c:when>
                        <c:when test="${recipientReq.status == 'REJECTED'}">
                            <span class="badge bg-danger">Rejected</span>
                        </c:when>
                    </c:choose>
                </div>
            </c:when>

            <%-- Hospital Details --%>
            <c:when test="${user.role == 'ROLE_HOSPITAL'}">
                <div class="mb-3"><strong>Contact Number:</strong> ${user.contactNo}</div>
            </c:when>

            <%-- Blood Bank Details --%>
            <c:when test="${user.role == 'ROLE_BLOODBANK'}">
                <div class="mb-3"><strong>Contact Number:</strong> ${roleEntity.contactNo}</div>
            </c:when>
        </c:choose>

        <!-- Action Buttons -->
        <div class="text-center mt-4">
            <c:if test="${user.role == 'ROLE_DONOR' || user.role == 'ROLE_RECIPIENT'}">
                <a href="<c:url value='/profile/edit'/>" class="btn btn-bloodify px-4 py-2 rounded-pill me-2">Edit Profile</a>
                <a href="<c:url value='/statusPage'/>" class="btn btn-outline-bloodify px-4 py-2 rounded-pill">Check Status</a>
            </c:if>
            <c:if test="${user.role == 'ROLE_HOSPITAL' || user.role == 'ROLE_BLOODBANK'}">
                <a href="<c:url value='/profile/edit'/>" class="btn btn-bloodify px-4 py-2 rounded-pill">Edit Details</a>
            </c:if>
        </div>
    </div>

    <!-- Donor Requests List -->
    <c:if test="${user.role == 'ROLE_DONOR'}">
        <div class="card p-4 shadow-sm mt-5" style="background-color: #fff; border-radius: 12px;">
            <h3 class="mb-3" style="color:#71816d;">My Donation Requests</h3>

            <c:choose>
                <c:when test="${empty donorRequests}">
                    <p>You haven’t made any donation requests yet.</p>
                </c:when>
                <c:otherwise>
                    <table class="table table-bordered">
                        <thead class="table-light">
                            <tr>
                                <th>Donation ID</th>
                                <th>Units</th>
                                <th>Last Donation Date</th>
                                <th>Preferred Date</th>
                                <th>Blood Group</th>
                                <th>Consent</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="req" items="${donorRequests}">
                                <tr>
                                    <td>${req.id}</td>
                                    <td>${req.units}</td>
                                    <td><c:out value="${req.lastDonationDate}"/></td>
                                    <td><c:out value="${req.preferredDate}"/></td>
                                    <td>${req.bloodGroup}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${req.consent}">Yes</c:when>
                                            <c:otherwise>No</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${req.status == 'PENDING'}">
                                                <span class="badge bg-warning text-dark">Pending</span>
                                            </c:when>
                                            <c:when test="${req.status == 'APPROVED'}">
                                                <span class="badge bg-success">Approved</span>
                                            </c:when>
                                            <c:when test="${req.status == 'REJECTED'}">
                                                <span class="badge bg-danger">Rejected</span>
                                            </c:when>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </c:if>
</div>

<%@ include file="../common/footer.jsp" %>
