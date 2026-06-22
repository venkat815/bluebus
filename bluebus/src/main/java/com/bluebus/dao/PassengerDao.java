package com.bluebus.dao;

import com.bluebus.entity.Passenger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PassengerDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public void savePassenger(Passenger p) {
        String sql = "INSERT INTO passengers (booking_id, passenger_name, age, gender, seat_number) VALUES (?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, p.getBookingId(), p.getPassengerName(), p.getAge(), p.getGender(), p.getSeatNumber());
    }

    public List<Passenger> getPassengersByBookingId(int bookingId) {
        String sql = "SELECT * FROM passengers WHERE booking_id = ?";
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            Passenger p = new Passenger();
            p.setId(rs.getInt("id"));
            p.setBookingId(rs.getInt("booking_id"));
            p.setPassengerName(rs.getString("passenger_name"));
            p.setAge(rs.getInt("age"));
            p.setGender(rs.getString("gender"));
            p.setSeatNumber(rs.getString("seat_number"));
            return p;
        }, bookingId);
    }
}