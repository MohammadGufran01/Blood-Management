<%@ include file="../common/header.jsp" %>

<div class="container my-5">
    <h2 class="text-center mb-4">Hospitals</h2>
    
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
            <c:forEach var="hospital" items="${hospitals}">
                <tr>
                    <td>${hospital.id}</td>
                    <td>${hospital.name}</td>
                    <td>${hospital.city}</td>
                    <td>${hospital.contactNo}</td>
                    <td>
                        <a href="<c:url value='/hospital/edit/${hospital.id}'/>" class="btn btn-sm btn-primary">Edit</a>
                        <a href="<c:url value='/hospital/delete/${hospital.id}'/>" class="btn btn-sm btn-danger" 
                           onclick="return confirm('Are you sure you want to delete this hospital?');">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<%@ include file="../common/footer.jsp" %>
