<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - Booking Confirmed!</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .navbar { background: #1a73e8; }
        .success-icon { font-size: 4rem; }
        .confirm-card { border-radius: 16px; border-top: 5px solid #28a745; }
        .detail-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #f0f0f0; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-dark mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/home">🚌 BlueBus</a>
        <a href="/myBookings" class="btn btn-outline-light btn-sm">My Bookings</a>
    </div>
</nav>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card confirm-card p-4 text-center mb-3">
                <div class="success-icon">✅</div>
                <h3 class="text-success mt-2">Booking Confirmed!</h3>
                <p class="text-muted">Your seat has been reserved successfully</p>
                <div class="bg-light rounded p-2 mb-3">
                    <small class="text-muted">Booking Reference</small>
                    <div class="fs-4 fw-bold text-primary">${booking.bookingRef}</div>
                </div>
            </div>

            <div class="card p-4 mb-3">
                <h6 class="text-muted mb-3">JOURNEY DETAILS</h6>
                <div class="detail-row"><span>Bus</span><strong>${booking.busName}</strong></div>
                <div class="detail-row"><span>Route</span><strong>${booking.fromCity} → ${booking.toCity}</strong></div>
                <div class="detail-row"><span>Date</span><strong>${booking.travelDate}</strong></div>
                <div class="detail-row"><span>Departure</span><strong>${booking.departureTime}</strong></div>
                <div class="detail-row"><span>Passengers</span><strong>${booking.totalPassengers}</strong></div>
                <div class="detail-row"><span>Total Amount</span><strong class="text-primary">₹${booking.totalAmount}</strong></div>
            </div>

            <c:if test="${payment != null}">
                <div class="card p-4 mb-3">
                    <h6 class="text-muted mb-3">PAYMENT DETAILS</h6>
                    <div class="detail-row"><span>Method</span><strong>${payment.paymentMethod}</strong></div>
                    <div class="detail-row"><span>Status</span>
                        <span class="badge bg-success">${payment.paymentStatus}</span></div>
                    <div class="detail-row"><span>Transaction ID</span><strong>${payment.transactionId}</strong></div>
                </div>
            </c:if>

            <div class="d-flex gap-2">
                <a href="/home" class="btn btn-outline-primary flex-fill">Back to Home</a>
                <a href="/myBookings" class="btn btn-primary flex-fill">View My Bookings</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>