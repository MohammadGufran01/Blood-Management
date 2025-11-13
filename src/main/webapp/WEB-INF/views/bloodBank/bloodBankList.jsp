<%@ include file="../common/header.jsp" %>

<div class="container my-5">
    <h2 class="text-center mb-4">Blood Banks</h2>
    
    <table class="table table-bordered table-hover table-striped text-center">
        <thead class="table-bloodify">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>City</th>
                <th>Contact</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="bloodBank" items="${bloodBanks}">
                <tr>
                    <td>${bloodBank.id}</td>
                    <td>${bloodBank.name}</td>
                    <td>${bloodBank.city}</td>
                    <td>${bloodBank.contactNo}</td>
                    <td>
                        <a href="<c:url value='/bloodbank/edit/${bloodBank.id}'/>" class="btn btn-sm btn-primary">Edit</a>
                        <a href="<c:url value='/bloodbank/delete/${bloodBank.id}'/>" class="btn btn-sm btn-danger" 
                           onclick="return confirm('Are you sure you want to delete this blood bank?');">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<%@ include file="../common/footer.jsp" %>
