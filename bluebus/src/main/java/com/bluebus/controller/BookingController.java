package com.bluebus.controller;

import com.bluebus.entity.*;
import com.bluebus.service.BookingService;
import com.bluebus.service.PaymentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Controller
public class BookingController {

    @Autowired
    private BookingService bookingService;

    @Autowired
    private PaymentService paymentService;

    @PostMapping("/passengerDetails")
    public String savePassengerDetails(
            @RequestParam("passengerName") List<String> names,
            @RequestParam("age") List<Integer> ages,
            @RequestParam("gender") List<String> genders,
            HttpSession session, Model model) {

        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        User user = (User) session.getAttribute("loggedInUser");
        Bus bus = (Bus) session.getAttribute("selectedBus");
        String travelDate = (String) session.getAttribute("travelDate");

        if (bus == null) return "redirect:/searchBus";

        // Build passenger list
        List<Passenger> passengers = new ArrayList<>();
        for (int i = 0; i < names.size(); i++) {
            Passenger p = new Passenger();
            p.setPassengerName(names.get(i));
            p.setAge(ages.get(i));
            p.setGender(genders.get(i));
            p.setSeatNumber("S" + (i + 1));
            passengers.add(p);
        }

        // Build booking
        Booking booking = new Booking();
        booking.setBookingRef("BB" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        booking.setUserId(user.getId());
        booking.setBusId(bus.getId());
        booking.setTravelDate(Date.valueOf(travelDate));
        booking.setTotalPassengers(passengers.size());
        booking.setTotalAmount(bus.getPrice() * passengers.size());
        booking.setBookingStatus("PENDING");

        // Save to session for payment step
        session.setAttribute("pendingBooking", booking);
        session.setAttribute("pendingPassengers", passengers);

        model.addAttribute("booking", booking);
        model.addAttribute("bus", bus);
        model.addAttribute("passengers", passengers);
        return "payment";
    }

    @PostMapping("/payment")
    public String processPayment(@RequestParam String paymentMethod,
                                 HttpSession session, Model model) {

        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        Booking booking = (Booking) session.getAttribute("pendingBooking");
        @SuppressWarnings("unchecked")
		List<Passenger> passengers = (List<Passenger>) session.getAttribute("pendingPassengers");

        if (booking == null) return "redirect:/searchBus";

        // Finalize booking
        booking.setBookingStatus("CONFIRMED");
        int bookingId = bookingService.createBooking(booking, passengers);
        booking.setId(bookingId);

        // Process payment
        Payment payment = new Payment();
        payment.setBookingId(bookingId);
        payment.setPaymentMethod(paymentMethod);
        payment.setAmount(booking.getTotalAmount());
        paymentService.processPayment(payment);

        // Clear session temp data
        session.removeAttribute("pendingBooking");
        session.removeAttribute("pendingPassengers");
        session.removeAttribute("selectedBus");

        return "redirect:/bookingConfirmation/" + bookingId;
    }

    @GetMapping("/bookingConfirmation/{bookingId}")
    public String bookingConfirmation(@PathVariable int bookingId,
                                      HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        Booking booking = bookingService.getBookingById(bookingId);
        Payment payment = paymentService.getPaymentByBookingId(bookingId);
        model.addAttribute("booking", booking);
        model.addAttribute("payment", payment);
        return "bookingConfirmation";
    }

    @GetMapping("/myBookings")
    public String myBookings(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        User user = (User) session.getAttribute("loggedInUser");
        List<Booking> bookings = bookingService.getBookingsByUserId(user.getId());
        model.addAttribute("bookings", bookings);
        return "myBookings";
    }
}