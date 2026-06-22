package com.bluebus.service;

import com.bluebus.dao.BookingDao;
import com.bluebus.dao.BusDao;
import com.bluebus.dao.PassengerDao;
import com.bluebus.entity.Booking;
import com.bluebus.entity.Passenger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookingServiceImpl implements BookingService {

    @Autowired
    private BookingDao bookingDao;
    @Autowired
    private PassengerDao passengerDao;
    @Autowired
    private BusDao busDao;

    @Override
    public int createBooking(Booking booking, List<Passenger> passengers) {
        int bookingId = bookingDao.saveBooking(booking);
        for (Passenger p : passengers) {
            p.setBookingId(bookingId);
            passengerDao.savePassenger(p);
        }
        busDao.updateAvailableSeats(booking.getBusId(), passengers.size());
        return bookingId;
    }

    @Override
    public Booking getBookingById(int id) {
        return bookingDao.getBookingById(id);
    }

    @Override
    public Booking getBookingByRef(String ref) {
        return bookingDao.getBookingByRef(ref);
    }

    @Override
    public List<Booking> getBookingsByUserId(int userId) {
        return bookingDao.getBookingsByUserId(userId);
    }
}