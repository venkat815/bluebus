package com.bluebus.service;

import com.bluebus.entity.Booking;
import com.bluebus.entity.Passenger;
import java.util.List;

public interface BookingService {
    int createBooking(Booking booking, List<Passenger> passengers);
    Booking getBookingById(int id);
    Booking getBookingByRef(String ref);
    List<Booking> getBookingsByUserId(int userId);
}