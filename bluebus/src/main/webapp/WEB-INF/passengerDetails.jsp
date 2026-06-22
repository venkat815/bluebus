<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - Passenger Details</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .navbar { background: #1a73e8; }
        .passenger-row { background: #f8f9ff; border-radius: 10px; padding: 16px; margin-bottom: 12px; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-dark mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/home">🚌 BlueBus</a>
    </div>
</nav>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <!-- Bus summary -->
            <div class="card mb-4 p-3 border-primary">
                <div class="row">
                    <div class="col"><strong>${bus.busName}</strong> (${bus.busType})</div>
                    <div class="col text-center">${bus.departureTime} → ${bus.arrivalTime}</div>
                    <div class="col text-end text-primary fw-bold">₹${bus.price}/person</div>
                </div>
            </div>

            <div class="card p-4">
                <h5 class="mb-4 text-primary">👤 Passenger Details</h5>
                <form method="post" action="/passengerDetails">
                    <div id="passengerForms">
                        <div class="passenger-row">
                            <h6>Passenger 1</h6>
                            <div class="row g-3">
                                <div class="col-md-5">
                                    <label class="form-label">Full Name</label>
                                    <input type="text" name="passengerName" class="form-control" required placeholder="Full name">
                                </div>
                                <div class="col-md-3">
                                    <label class="form-label">Age</label>
                                    <input type="number" name="age" class="form-control" required min="1" max="120" placeholder="Age">
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label">Gender</label>
                                    <select name="gender" class="form-select" required>
                                        <option value="">Select</option>
                                        <option>Male</option>
                                        <option>Female</option>
                                        <option>Other</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <button type="button" class="btn btn-outline-primary btn-sm mb-3" onclick="addPassenger()">+ Add Passenger</button>
                    <button type="submit" class="btn btn-primary w-100 py-2">Proceed to Payment</button>
                </form>
            </div>
        </div>
    </div>
</div>
<script>
let count = 1;
function addPassenger() {
    count++;
    const div = document.createElement('div');
    div.className = 'passenger-row';
    div.innerHTML = `<h6>Passenger ${count}</h6>
    <div class="row g-3">
        <div class="col-md-5"><label class="form-label">Full Name</label>
            <input type="text" name="passengerName" class="form-control" required placeholder="Full name"></div>
        <div class="col-md-3"><label class="form-label">Age</label>
            <input type="number" name="age" class="form-control" required min="1" max="120" placeholder="Age"></div>
        <div class="col-md-4"><label class="form-label">Gender</label>
            <select name="gender" class="form-select" required>
                <option value="">Select</option><option>Male</option><option>Female</option><option>Other</option>
            </select></div>
    </div>`;
    document.getElementById('passengerForms').appendChild(div);
}
</script>
</body>
</html>