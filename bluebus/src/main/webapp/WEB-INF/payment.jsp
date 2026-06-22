<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - Payment</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        .navbar { background: #1a73e8; }
        .payment-option { border: 2px solid #dee2e6; border-radius: 10px; padding: 14px; cursor: pointer; transition: all 0.2s; }
        .payment-option:hover, .payment-option.selected { border-color: #1a73e8; background: #e8f0fe; }
        .amount-box { background: #1a73e8; color: white; border-radius: 12px; padding: 20px; text-align: center; }
        #cardFields, #upiField { display: none; }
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
        <div class="col-md-7">
            <!-- Amount summary -->
            <div class="amount-box mb-4">
                <div class="fs-5">Total Amount</div>
                <div class="display-5 fw-bold">₹${booking.totalAmount}</div>
                <small>${booking.totalPassengers} passenger(s) · Booking Ref: ${booking.bookingRef}</small>
            </div>

            <div class="card p-4">
                <h5 class="mb-4 text-primary">💳 Choose Payment Method</h5>
                <form method="post" action="/payment">
                    <div class="row g-3 mb-3">
                        <div class="col-md-4">
                            <div class="payment-option" onclick="selectMethod('CARD', this)">
                                <input type="radio" name="paymentMethod" value="CARD" id="card" style="display:none">
                                <div class="text-center">💳<br><strong>Card</strong></div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="payment-option" onclick="selectMethod('UPI', this)">
                                <input type="radio" name="paymentMethod" value="UPI" id="upi" style="display:none">
                                <div class="text-center">📱<br><strong>UPI</strong></div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="payment-option" onclick="selectMethod('NET_BANKING', this)">
                                <input type="radio" name="paymentMethod" value="NET_BANKING" id="nb" style="display:none">
                                <div class="text-center">🏦<br><strong>Net Banking</strong></div>
                            </div>
                        </div>
                    </div>

                    <!-- Card Fields -->
                    <div id="cardFields">
                        <div class="mb-2"><input type="text" class="form-control" placeholder="Card Number (dummy)" maxlength="16"></div>
                        <div class="row g-2">
                            <div class="col"><input type="text" class="form-control" placeholder="MM/YY"></div>
                            <div class="col"><input type="text" class="form-control" placeholder="CVV" maxlength="3"></div>
                        </div>
                    </div>

                    <!-- UPI Field -->
                    <div id="upiField">
                        <input type="text" class="form-control" placeholder="Enter UPI ID (e.g. name@upi)">
                    </div>

                    <button type="submit" class="btn btn-success w-100 mt-4 py-2 fw-bold" id="payBtn">Pay ₹${booking.totalAmount}</button>
                </form>
            </div>
        </div>
    </div>
</div>
<script>
function selectMethod(method, el) {
    document.querySelectorAll('.payment-option').forEach(e => e.classList.remove('selected'));
    el.classList.add('selected');
    document.getElementById(method === 'CARD' ? 'card' : method === 'UPI' ? 'upi' : 'nb').checked = true;
    document.getElementById('cardFields').style.display = method === 'CARD' ? 'block' : 'none';
    document.getElementById('upiField').style.display = method === 'UPI' ? 'block' : 'none';
}
</script>
</body>
</html>