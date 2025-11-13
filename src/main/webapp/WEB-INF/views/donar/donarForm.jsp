<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <div class="card p-4 shadow-sm">
        <h2 class="text-center mb-4">Donate Blood</h2>

        <form action="<c:url value='/donor/donationRequest'/>" method="post">
            
            <!-- Hidden fields -->
            <input type="hidden" name="donationCenter" value="${donationRequest.donationCenter}"/>
            <input type="hidden" name="donationCenterId" value="${donationRequest.donationCenterId}"/>
			<input type="hidden" name="status" value="PENDING" > 
            <!-- Units -->
            <div class="mb-3">
                <label class="form-label">Units (ml)</label>
                <input type="number" name="units" class="form-control" required min="100" step="50"/>
            </div>

            <!-- Last Donation Date -->
            <div class="mb-3">
                <label class="form-label">Last Donation Date</label>
                <input type="date" name="lastDonationDate" class="form-control"/>
            </div>

            <!-- Preferred Donation Date -->
            <div class="mb-3">
                <label class="form-label">Preferred Donation Date</label>
                <input type="date" name="preferredDate" class="form-control" required/>
            </div>

            <!-- Blood Group -->
            <div class="mb-3">
                <label class="form-label">Blood Group</label>
                <select name="bloodGroup" class="form-select" required>
                    <option value="">-- Select --</option>
                    <option>A+</option><option>A-</option>
                    <option>B+</option><option>B-</option>
                    <option>O+</option><option>O-</option>
                    <option>AB+</option><option>AB-</option>
                </select>
            </div>

            <!-- Health Issues -->
            <div class="mb-3">
                <label class="form-label">Health Issues (if any)</label><br/>
                <input type="checkbox" name="healthIssues" value="Diabetes"/> Diabetes <br/>
                <input type="checkbox" name="healthIssues" value="Hypertension"/> Hypertension <br/>
                <input type="checkbox" name="healthIssues" value="Heart Disease"/> Heart Disease <br/>
                <input type="checkbox" name="healthIssues" value="Other"/> Other <br/>
            </div>

            <!-- Consent -->
            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" name="consent" value="true" required/>
                <label class="form-check-label">I confirm that I am willing to donate blood</label>
            </div>

            <div class="text-center">
                <button type="submit" class="btn btn-danger">Confirm Donation</button>
            </div>
        </form>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>
