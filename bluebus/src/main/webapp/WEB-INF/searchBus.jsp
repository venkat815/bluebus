<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - Search Buses</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .navbar { background: #1a73e8; }
        .search-card { border-radius: 16px; box-shadow: 0 4px 24px rgba(0,0,0,0.12); }
        .btn-search { background: #1a73e8; color: white; border: none; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-dark mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/home">🚌 BlueBus</a>
        <div>
            <a href="/myBookings" class="btn btn-outline-light btn-sm me-2">My Bookings</a>
            <a href="/logout" class="btn btn-light btn-sm">Logout</a>
        </div>
    </div>
</nav>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card search-card p-4">
                <h4 class="mb-4 text-primary">🔍 Search Available Buses</h4>
                <form method="post" action="/searchBus">
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">From City</label>
                            <input type="text" name="fromCity" class="form-control" required placeholder="e.g. Chennai">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">To City</label>
                            <input type="text" name="toCity" class="form-control" required placeholder="e.g. Bangalore">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Travel Date</label>
                            <input type="date" name="travelDate" class="form-control" required
                                   min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                        </div>
                    </div>
                    <button type="submit" class="btn btn-search w-100 mt-4 py-2 fw-semibold">Search Buses</button>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>