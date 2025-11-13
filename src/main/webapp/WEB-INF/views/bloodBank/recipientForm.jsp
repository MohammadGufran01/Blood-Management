<%@ include file="../common/header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <div class="card shadow-sm border-0 p-4" style="background-color: #ffffff; border-radius: 12px;">
        <h2 class="text-center mb-4 text-dark">Request Blood</h2>

        <!-- Recipient Form -->
        <form action="<c:url value='/hospital/recipientRequest'/>" method="post">
			
			<!-- name Required -->
			<div class="mb-3">
				 <label for="name" class="form-label">Enter patient name</label>
				<input type="text" class="form-control" id="name" name="name" min="100" step="50" required>
			</div>	
		
			<!-- phone number Required -->
			<div class="mb-3">
				 <label for="phoneNo" class="form-label">Enter patient number</label>
				 <input type="number" class="form-control" id="phoneNo" name="phoneNo" required>
			</div>	
						 
			<!-- email Required -->
			<div class="mb-3">
				<label for="email" class="form-label">Enter patient email</label>
				<input type="email" class="form-control" id="email" name="email" min="100" step="50" required>
			 </div>				 
		
            <!-- Required Blood Group -->
            <div class="mb-3">
                <label for="bloodGroup" class="form-label">Required Blood Group</label>
                <select class="form-select" id="bloodGroup" name="bloodGroup" required>
                    <option value="">-- Select Blood Group --</option>
                    <option value="A+">A+</option>
                    <option value="A-">A-</option>
                    <option value="B+">B+</option>
                    <option value="B-">B-</option>
                    <option value="O+">O+</option>
                    <option value="O-">O-</option>
                    <option value="AB+">AB+</option>
                    <option value="AB-">AB-</option>
                </select>
            </div>

            <!-- Units Required -->
            <div class="mb-3">
                <label for="units" class="form-label">Units Required (ml)</label>
                <input type="number" class="form-control" id="units" name="units" min="100" step="50" required>
            </div>

            <!-- Needed By Date -->
            <div class="mb-3">
                <label for="neededBy" class="form-label">Needed By (Optional)</label>
                <input type="date" class="form-control" id="neededBy" name="neededBy" >
            </div>

            <!-- City -->
            <div class="mb-3">
                <label for="city" class="form-label">City / Location</label>
                <input type="text" class="form-control" id="city" name="city" required>
            </div>

            <!-- Request Type -->
            <div class="mb-3">
                <label for="requestType" class="form-label">Request Type</label>
                <select class="form-select" id="requestType" name="requestType" required>
                    <option value="">-- Select Type --</option>
                    <option value="EMERGENCY">Emergency</option>
                    <option value="NORMAL">Normal</option>
                </select>
            </div>

            <!-- Notes -->
            <div class="mb-3">
                <label for="notes" class="form-label">Additional Notes (optional)</label>
                <textarea class="form-control" id="notes" name="notes" rows="3" placeholder="Write any important details here..."></textarea>
            </div>

            <!-- Submit -->
            <div class="text-center">
                <button type="submit" class="btn btn-danger px-4 py-2 rounded-pill">
                    Submit Request
                </button>
            </div>
        </form>
    </div>
	<!-- Back Button -->
	  <div class="text-center mt-4">
	    <a href="<c:url value='/hospital/dashboard'/>" class="btn btn-secondary">Back to Dashboard</a>
	  </div>
	</div>
</div>

<%@ include file="../common/footer.jsp" %>
