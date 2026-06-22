package com.bluebus.dao;

import com.bluebus.entity.Booking;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.*;
import java.util.List;

@Repository
public class BookingDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public int saveBooking(Booking booking) {
        String sql = "INSERT INTO bookings (booking_ref, user_id, bus_id, travel_date, " +
                     "total_passengers, total_amount, booking_status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        KeyHolder keyHolder = new GeneratedKeyHolder();
        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, booking.getBookingRef());
            ps.setInt(2, booking.getUserId());
            ps.setInt(3, booking.getBusId());
            ps.setDate(4, booking.getTravelDate());
            ps.setInt(5, booking.getTotalPassengers());
            ps.setDouble(6, booking.getTotalAmount());
            ps.setString(7, booking.getBookingStatus());
            return ps;
        }, keyHolder);
        return keyHolder.getKey().intValue();
    }

    public Booking getBookingById(int id) {
        try {
            String sql = "SELECT b.*, bs.bus_name, bs.from_city, bs.to_city, bs.departure_time " +
                         "FROM bookings b JOIN buses bs ON b.bus_id = bs.id WHERE b.id = ?";
            return jdbcTemplate.queryForObject(sql, bookingRowMapper(), id);
        } catch (Exception e) {
            return null;
        }
    }

    public Booking getBookingByRef(String ref) {
        try {
            String sql = "SELECT b.*, bs.bus_name, bs.from_city, bs.to_city, bs.departure_time " +
                         "FROM bookings b JOIN buses bs ON b.bus_id = bs.id WHERE b.booking_ref = ?";
            return jdbcTemplate.queryForObject(sql, bookingRowMapper(), ref);
        } catch (Exception e) {
            return null;
        }
    }

    public List<Booking> getBookingsByUserId(int userId) {
        String sql = "SELECT b.*, bs.bus_name, bs.from_city, bs.to_city, bs.departure_time " +
                     "FROM bookings b JOIN buses bs ON b.bus_id = bs.id WHERE b.user_id = ? ORDER BY b.booked_at DESC";
        return jdbcTemplate.query(sql, bookingRowMapper(), userId);
    }

    private RowMapper<Booking> bookingRowMapper() {
        return (rs, rowNum) -> {
            Booking b = new Booking();
            b.setId(rs.getInt("id"));
            b.setBookingRef(rs.getString("booking_ref"));
            b.setUserId(rs.getInt("user_id"));
            b.setBusId(rs.getInt("bus_id"));
            b.setTravelDate(rs.getDate("travel_date"));
            b.setTotalPassengers(rs.getInt("total_passengers"));
            b.setTotalAmount(rs.getDouble("total_amount"));
            b.setBookingStatus(rs.getString("booking_status"));
            b.setBookedAt(rs.getTimestamp("booked_at"));
            b.setBusName(rs.getString("bus_name"));
            b.setFromCity(rs.getString("from_city"));
            b.setToCity(rs.getString("to_city"));
            b.setDepartureTime(rs.getString("departure_time"));
            return b;
        };
    }
}