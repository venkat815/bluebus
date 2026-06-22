<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - My Bookings</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .navbar { background: #1a73e8; }
        .booking-card { border-radius: 12px; border-left: 4px solid #1a73e8; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-dark mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/home">🚌 BlueBus</a>
        <div>
            <a href="/searchBus" class="btn btn-outline-light btn-sm me-2">Search Bus</a>
            <a href="/logout" class="btn btn-light btn-sm">Logout</a>
        </div>
    </div>
</nav>
<div class="container">
    <h4 class="mb-4">📋 My Bookings</h4>
    <c:choose>
        <c:when test="${empty bookings}">
            <div class="text-center py-5">
                <h4>No bookings yet</h4>
                <a href="/searchBus" class="btn btn-primary mt-2">Book Now</a>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="b" items="${bookings}">
                <div class="card booking-card mb-3 p-3">
                    <div class="row align-items-center">
                        <div class="col-md-2">
                            <small class="text-muted">Ref</small>
                            <div class="fw-bold text-primary small">${b.bookingRef}</div>
                        </div>
                        <div class="col-md-3">
                            <div class="fw-semibold">${b.busName}</div>
                            <small class="text-muted">${b.fromCity} → ${b.toCity}</small>
                        </div>
                        <div class="col-md-2">
                            <small class="text-muted">Date</small>
                            <div>${b.travelDate}</div>
                        </div>
                        <div class="col-md-2">
                            <small class="text-muted">Departure</small>
                            <div>${b.departureTime}</div>
                        </div>
                        <div class="col-md-2">
                            <small class="text-muted">Amount</small>
                            <div class="text-primary fw-bold">₹${b.totalAmount}</div>
                        </div>
                        <div class="col-md-1">
                            <span class="badge bg-success">${b.bookingStatus}</span>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>