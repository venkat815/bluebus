package com.bluebus.service;

import com.bluebus.entity.Payment;

public interface PaymentService {
    void processPayment(Payment payment);
    Payment getPaymentByBookingId(int bookingId);
}