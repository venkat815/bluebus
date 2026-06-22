package com.bluebus.dao;

import com.bluebus.entity.Payment;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class PaymentDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public void savePayment(Payment payment) {
        String sql = "INSERT INTO payments (booking_id, payment_method, amount, payment_status, transaction_id) VALUES (?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql,
                payment.getBookingId(),
                payment.getPaymentMethod(),
                payment.getAmount(),
                payment.getPaymentStatus(),
                payment.getTransactionId());
    }

    public Payment getPaymentByBookingId(int bookingId) {
        try {
            String sql = "SELECT * FROM payments WHERE booking_id = ?";
            return jdbcTemplate.queryForObject(sql, (rs, rowNum) -> {
                Payment p = new Payment();
                p.setId(rs.getInt("id"));
                p.setBookingId(rs.getInt("booking_id"));
                p.setPaymentMethod(rs.getString("payment_method"));
                p.setAmount(rs.getDouble("amount"));
                p.setPaymentStatus(rs.getString("payment_status"));
                p.setTransactionId(rs.getString("transaction_id"));
                p.setPaidAt(rs.getTimestamp("paid_at"));
                return p;
            }, bookingId);
        } catch (Exception e) {
            return null;
        }
    }
}