<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - Available Buses</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .navbar { background: #1a73e8; }
        .bus-card { border-radius: 12px; border-left: 4px solid #1a73e8; transition: box-shadow 0.2s; }
        .bus-card:hover { box-shadow: 0 4px 20px rgba(0,0,0,0.12); }
        .weather-card { background: linear-gradient(135deg, #e3f2fd, #bbdefb); border-radius: 12px; }
        .price-tag { color: #1a73e8; font-size: 1.4rem; font-weight: 700; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-dark mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/home">🚌 BlueBus</a>
        <div>
            <a href="/searchBus" class="btn btn-outline-light btn-sm me-2">New Search</a>
            <a href="/logout" class="btn btn-light btn-sm">Logout</a>
        </div>
    </div>
</nav>
<div class="container">

    <!-- Weather Widget -->
    <c:if test="${weather.status == 'ok'}">
        <div class="weather-card p-3 mb-4 d-flex align-items-center gap-4">
            <div>
                <h6 class="mb-0 text-primary">🌤 Weather at ${weather.city}</h6>
                <small class="text-muted">Destination forecast</small>
            </div>
            <div class="ms-3"><strong>${weather.temperature}°C</strong></div>
            <div><span class="text-capitalize">${weather.condition}</span></div>
            <div>💧 Humidity: ${weather.humidity}</div>
        </div>
    </c:if>
    <c:if test="${weather.status != 'ok'}">
        <div class="alert alert-info py-2">🌤 Weather information unavailable for ${toCity}.</div>
    </c:if>

    <!-- Search summary -->
    <h5 class="mb-3">Buses from <strong>${fromCity}</strong> to <strong>${toCity}</strong> on <strong>${travelDate}</strong></h5>

    <c:choose>
        <c:when test="${empty buses}">
            <div class="alert alert-warning text-center py-5">
                <h4>😕 No buses found</h4>
                <p>Try different cities or date.</p>
                <a href="/searchBus" class="btn btn-primary">Search Again</a>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach var="bus" items="${buses}">
                <div class="card bus-card mb-3 p-3">
                    <div class="row align-items-center">
                        <div class="col-md-3">
                            <h6 class="mb-1">${bus.busName}</h6>
                            <small class="text-muted">${bus.busNumber}</small><br>
                            <span class="badge bg-secondary">${bus.busType}</span>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="fw-bold">${bus.departureTime}</div>
                            <small class="text-muted">${bus.fromCity}</small>
                            <div class="text-muted">→</div>
                            <div class="fw-bold">${bus.arrivalTime}</div>
                            <small class="text-muted">${bus.toCity}</small>
                        </div>
                        <div class="col-md-3 text-center">
                            <div>💺 <strong>${bus.availableSeats}</strong> seats available</div>
                        </div>
                        <div class="col-md-3 text-end">
                            <div class="price-tag">₹${bus.price}</div>
                            <small class="text-muted d-block mb-2">per person</small>
                            <a href="/selectBus/${bus.id}?travelDate=${travelDate}" class="btn btn-primary btn-sm px-4">Select</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>