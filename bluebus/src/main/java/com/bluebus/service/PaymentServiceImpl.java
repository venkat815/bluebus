package com.bluebus.service;

import com.bluebus.dao.PaymentDao;
import com.bluebus.entity.Payment;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Service
public class PaymentServiceImpl implements PaymentService {

    @Autowired
    private PaymentDao paymentDao;

    @Override
    public void processPayment(Payment payment) {
        payment.setPaymentStatus("SUCCESS");
        payment.setTransactionId("TXN" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        paymentDao.savePayment(payment);
    }

    @Override
    public Payment getPaymentByBookingId(int bookingId) {
        return paymentDao.getPaymentByBookingId(bookingId);
    }
}