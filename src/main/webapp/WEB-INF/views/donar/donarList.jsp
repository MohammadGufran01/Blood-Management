<!-- Manage Blood Banks -->
<h2 class="mb-4" style="color:#71816d;">Manage Blood Banks</h2>

<!-- Search Bar -->
<div class="input-group mb-3">
    <span class="input-group-text"><i class="bi bi-search"></i></span>
    <input type="text" id="bloodbank-search" class="form-control" placeholder="Search blood bank by name or city...">
</div>

<div class="table-responsive shadow-sm rounded mb-5" id="bloodBanks">
    <table class="table table-hover align-middle">
        <thead class="table-light">
        <tr>
            <th>Name</th>
            <th>Contact No</th>
            <th>City</th>
            <th>Make Request</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach items="${bloodBank}" var="b">
            <tr>
                <td>${b.user.name}</td>
                <td>${b.contact}</td>
                <td>${b.user.city}</td>
                <td>
                    <!-- Button to open modal -->
                    <button class="btn btn-sm btn-primary" data-bs-toggle="modal"
                            data-bs-target="#requestModal" 
                            data-bloodbankid="${b.id}" 
                            data-bloodbankname="${b.user.name}">
                        Request
                    </button>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>
