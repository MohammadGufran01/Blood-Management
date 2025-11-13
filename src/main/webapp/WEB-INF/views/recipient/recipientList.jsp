<%@ include file="../common/header.jsp" %>

<div class="container my-5">
    <h2 class="text-center mb-4">Recipient Requests</h2>
    
    <table class="table table-bordered table-hover table-striped text-center">
        <thead class="table-bloodify">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Blood Group</th>
                <th>Quantity</th>
                <th>City</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="recipient" items="${recipients}">
                <tr>
                    <td>${recipient.id}</td>
                    <td>${recipient.name}</td>
                    <td>${recipient.bloodGroup}</td>
                    <td>${recipient.quantity}</td>
                    <td>${recipient.city}</td>
                    <td>
                        <a href="<c:url value='/recipient/edit/${recipient.id}'/>" class="btn btn-sm btn-primary">Edit</a>
                        <a href="<c:url value='/recipient/delete/${recipient.id}'/>" class="btn btn-sm btn-danger" 
                           onclick="return confirm('Are you sure you want to delete this request?');">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<%@ include file="../common/footer.jsp" %>
