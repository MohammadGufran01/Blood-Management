<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
  /* Wrapper for both tables to stay responsive */
  .tables-wrapper {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
  }

  .table-card {
    flex: 1 1 100%; /* Default full width on small screens */
    min-width: 320px;
  }

  @media (min-width: 768px) {
    .table-card {
      flex: 1 1 48%; /* Two tables side by side on medium+ screens */
    }
  }

  #searchInput {
    max-width: 400px;
    margin: 0 auto 25px auto;
  }

  /* Optional: make tables scroll horizontally on small screens */
  .table-responsive {
    overflow-x: auto;
  }
</style>

<div class="container my-5">
  <h2 class="mb-4 text-dark text-center">Hospital Donor & Recipient Management</h2>

  <!-- Common Search -->
  <div class="text-center">
    <input type="text" id="searchInput" class="form-control" placeholder="Search Donor or Recipient...">
  </div>

  <div class="tables-wrapper mt-4">
    <!-- Donor List -->
    <div class="card shadow-sm table-card">
      <div style="display:flex; justify-content:space-between;" class="card-header bg-dark text-white">
        <h4 class="mb-0">Donor List</h4>
		<a class="btn btn-primary" href="<c:url value='/hospital/donationRequests'/>">See Requests</a>

      </div>
	  
      <div class="card-body table-responsive">
		
        <table class="table table-bordered align-middle donorTable">
          <thead class="table-secondary">
            <tr>
              <th>Name</th>
              <th>Blood Group</th>
              <th>Units</th>
              <th>Donation Center</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>
		  <tbody>
		    <c:choose>
		      <c:when test="${not empty donationReqHospital}">
		        <c:forEach var="donation" items="${donationReqHospital}">
		          <tr>
		            <td>${donation.user.name}</td>
		            <td>${donation.bloodGroup}</td>
		            <td>${donation.units}</td>
		            <td>${donation.donationCenter}</td>
		            <td>${donation.status}</td>
		            <td>
		              <c:choose>

		                
		                <c:when test="${donation.status == 'PENDING'}">
		                  <form action="<c:url value='/hospital/acceptDonor'/>" method="post">
		                    <input type="hidden" name="donorId" value="${donation.id}">
		                    <input type="hidden" name="status" value="ACCEPTED">
		                    <button type="submit" class="btn btn-sm btn-success">Accept</button>
		                  </form>
		                </c:when>

		                
		                <c:when test="${donation.status == 'ACCEPTED'}">
		                  <span class="badge bg-success">Accepted</span>
		                  <form action="<c:url value='/hospital/confirmDonor'/>" method="post" class="mt-1">
		                    <input type="hidden" name="donorId" value="${donation.id}">
		                    <input type="hidden" name="status" value="CONFIRMED">
		                    <button type="submit" class="btn btn-sm btn-primary">Confirm</button>
		                  </form>
		                </c:when>

		               
		                <c:when test="${donation.status == 'CONFIRMED'}">
		                  <span class="badge bg-primary">Confirmed</span>
		                </c:when>

		               
		                <c:otherwise>
		                  <span class="text-muted">Unknown</span>
		                </c:otherwise>

		              </c:choose>
		            </td>
		          </tr>
		        </c:forEach>
		      </c:when>

		      <c:otherwise>
		        <tr>
		          <td colspan="6" class="text-center text-muted">
		            No donation requests for your hospital.
		          </td>
		        </tr>
		      </c:otherwise>
		    </c:choose>
		  </tbody>

        </table>
      </div>
    </div>

    <!-- Recipient List -->
    <div class="card shadow-sm table-card">
      <div class="card-header bg-dark text-white">
        <h4 class="mb-0">Recipient List</h4>
      </div>
      <div class="card-body table-responsive">
        <table class="table table-bordered align-middle recipientTable">
          <thead class="table-secondary">
            <tr>
              <th>Name</th>
              <th>Blood Group</th>
              <th>City</th>
              <th>Needed Units</th>
              <th>Needed By</th>
              <th>Status</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="recipient" items="${hRecipient}">
              <tr>
                <td>${recipient.name}</td>
                <td>${recipient.bloodGroup}</td>
                <td>${recipient.user.city}</td>
                <td>${recipient.units}</td>
                <td>${recipient.neededBy}</td>
                <td>Pending</td>
                <td>
                  <form action="<c:url value='/hospital/approveRecipient'/>" method="post">
                    <input type="hidden" name="recipientId" value="${recipient.id}">
                    <button type="submit" class="btn btn-sm btn-primary">Approve</button>
                  </form>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- Back Button -->
  <div class="text-center mt-4">
    <a href="<c:url value='/hospital/dashboardOrg'/>" class="btn btn-secondary">Back to Dashboard</a>
  </div>
</div>

<!-- Search Script -->
<script>
  document.getElementById("searchInput").addEventListener("keyup", function () {
    let filter = this.value.toLowerCase();
    let rows = document.querySelectorAll(".donorTable tbody tr, .recipientTable tbody tr");

    rows.forEach(function (row) {
      let text = row.textContent.toLowerCase();
      row.style.display = text.includes(filter) ? "" : "none";
    });
  });
</script>
