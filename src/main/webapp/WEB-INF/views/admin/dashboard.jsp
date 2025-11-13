<%@ include file="../common/header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">

    <!-- Dashboard Hero Section -->
    <div class="row align-items-center my-5">
        <div class="col-md-12 text-center">
            <h1 class="fw-bold" style="color:#71816d;">Welcome, Admin</h1>
            <p class="lead">Manage donors, recipients, hospitals, blood banks, and donation requests efficiently.</p>
        </div>
    </div>

    <!-- Dashboard Cards Overview -->
    <div class="row text-center mb-5">
        <div class="col-md-3 mb-4">
            <div class="card p-4 h-100 shadow-sm border-0" style="background-color:#f8f9fa;">
                <h5>Total Donors</h5>
                <h2 class="fw-bold text-danger">${donorCount}</h2>
                <a href="<c:url value='/donor/list'/>" class="btn btn-bloodify mt-2">View Donors</a>
            </div>
        </div>
        <div class="col-md-3 mb-4">
            <div class="card p-4 h-100 shadow-sm border-0" style="background-color:#f8f9fa;">
                <h5>Total Recipients</h5>
                <h2 class="fw-bold text-success">${bloodBankCount}</h2>
                <a href="<c:url value='/recipient/list'/>" class="btn btn-bloodify mt-2">View Recipients</a>
            </div>
        </div>
        <div class="col-md-3 mb-4">
            <div class="card p-4 h-100 shadow-sm border-0" style="background-color:#f8f9fa;">
                <h5>Total Hospitals</h5>
                <h2 class="fw-bold text-primary">${hospitalCount}</h2>
                <a href="<c:url value='/hospital/list'/>" class="btn btn-bloodify mt-2">View Hospitals</a>
            </div>
        </div>
        <div class="col-md-3 mb-4">
            <div class="card p-4 h-100 shadow-sm border-0" style="background-color:#f8f9fa;">
                <h5>Total Blood Banks</h5>
                <h2 class="fw-bold text-warning">${bloodBankCount}</h2>
                <a href="<c:url value='/bloodbank/list'/>" class="btn btn-bloodify mt-2">View Blood Banks</a>
            </div>
        </div>
    </div>

    <!-- Manage Donors -->
    <h2 class="mb-4" style="color:#71816d;">Manage Donors</h2>
    <div class="table-responsive shadow-sm rounded mb-5" id="donors">
        <table class="table table-hover">
            <thead class="table-light">
            <tr>
                <th>Name</th>
                <th>Blood Group</th>
                <th>Email</th>
                <th>Last Donation</th>
                <th>Consent</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${donors}" var="donor">
                <tr>
                    <td>${donor.user.name}</td>
                    <td>${donor.bloodGroup}</td>
                    <td>${donor.user.email}</td>
                    <td>${donor.lastDonationDate}</td>
                    <td>
                        <c:choose>
                            <c:when test="${donor.consent}">
                                <span class="badge bg-success">Yes</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-danger">No</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Manage Recipients -->
    <h2 class="mb-4" style="color:#71816d;">Manage Recipients</h2>
    <div class="table-responsive shadow-sm rounded mb-5">
        <table class="table table-hover">
            <thead class="table-light">
            <tr>
                <th>Name</th>
                <th>Blood Group</th>
                <th>Units Needed</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${recipient}" var="rec">
                <tr>
                    <td>${rec.user.name}</td>
                    <td>${rec.bloodGroup}</td>
                    <td>${rec.units}</td>
                    <!-- Optional status column -->
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Manage Hospitals -->
    <h2 class="mb-4" style="color:#71816d;">Manage Hospitals</h2>
    <div class="table-responsive shadow-sm rounded mb-5">
        <table class="table table-hover">
            <thead class="table-light">
            <tr>
                <th>Name</th>
                <th>Address</th>
                <th>Hospital Type</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${hospital}" var="h">
                <tr>
                    <td>${h.user.name}</td>
                    <td>${h.address}</td>
                    <td>${h.hospitalType}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Manage Blood Banks -->
    <h2 class="mb-4" style="color:#71816d;">Manage Blood Banks</h2>
    <div class="table-responsive shadow-sm rounded mb-5">
        <table class="table table-hover">
            <thead class="table-light">
            <tr>
                <th>Name</th>
                <th>Contact No</th>
                <th>City</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${bloodBank}" var="b">
                <tr>
                    <td>${b.user.name}</td>
                    <td>today</td>
                    <td>${b.user.city}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

</div>

<%@ include file="../common/footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- Optional Donor Search -->
<script>
    // Simple search filter for donors
    let donorSearch = document.getElementById('donor-search');
    if(donorSearch){
        donorSearch.addEventListener('keyup', function(){
            let filter = this.value.toLowerCase();
            let rows = document.querySelectorAll('#donors tbody tr');
            rows.forEach(row => {
                let name = row.cells[0].textContent.toLowerCase();
                let blood = row.cells[1].textContent.toLowerCase();
                row.style.display = (name.includes(filter) || blood.includes(filter)) ? '' : 'none';
            });
        });
    }
</script>
