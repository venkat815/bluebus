package com.bluebus.dao;

import com.bluebus.entity.Bus;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class BusDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private RowMapper<Bus> busRowMapper = new RowMapper<Bus>() {
        @Override
        public Bus mapRow(ResultSet rs, int rowNum) throws SQLException {
            Bus b = new Bus();
            b.setId(rs.getInt("id"));
            b.setBusName(rs.getString("bus_name"));
            b.setBusNumber(rs.getString("bus_number"));
            b.setFromCity(rs.getString("from_city"));
            b.setToCity(rs.getString("to_city"));
            b.setDepartureTime(rs.getString("departure_time"));
            b.setArrivalTime(rs.getString("arrival_time"));
            b.setTotalSeats(rs.getInt("total_seats"));
            b.setAvailableSeats(rs.getInt("available_seats"));
            b.setPrice(rs.getDouble("price"));
            b.setBusType(rs.getString("bus_type"));
            b.setTravelDate(rs.getDate("travel_date"));
            return b;
        }
    };

    public List<Bus> searchBuses(String fromCity, String toCity, String travelDate) {
        String sql = "SELECT * FROM buses WHERE LOWER(from_city) = LOWER(?) " +
                     "AND LOWER(to_city) = LOWER(?) AND available_seats > 0";
        return jdbcTemplate.query(sql, busRowMapper, fromCity, toCity);
    }

    public Bus getBusById(int id) {
        try {
            String sql = "SELECT * FROM buses WHERE id = ?";
            return jdbcTemplate.queryForObject(sql, busRowMapper, id);
        } catch (Exception e) {
            return null;
        }
    }

    public void updateAvailableSeats(int busId, int seatsBooked) {
        String sql = "UPDATE buses SET available_seats = available_seats - ? WHERE id = ?";
        jdbcTemplate.update(sql, seatsBooked, busId);
    }
}