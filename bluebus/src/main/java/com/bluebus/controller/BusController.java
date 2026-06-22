package com.bluebus.controller;

import com.bluebus.entity.Bus;
import com.bluebus.service.BusService;
import com.bluebus.service.WeatherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class BusController {

    @Autowired
    private BusService busService;

    @Autowired
    private WeatherService weatherService;

    @GetMapping("/searchBus")
    public String searchBusPage(HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";
        return "searchBus";
    }

    @PostMapping("/searchBus")
    public String searchBusPost(@RequestParam String fromCity,
                                @RequestParam String toCity,
                                @RequestParam String travelDate,
                                HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        List<Bus> buses = busService.searchBuses(fromCity, toCity, travelDate);
        model.addAttribute("buses", buses);
        model.addAttribute("fromCity", fromCity);
        model.addAttribute("toCity", toCity);
        model.addAttribute("travelDate", travelDate);

        // Weather for destination
        Map<String, String> weather = weatherService.getWeather(toCity);
        model.addAttribute("weather", weather);

        return "busList";
    }

    @GetMapping("/selectBus/{busId}")
    public String selectBus(@PathVariable int busId,
                            @RequestParam String travelDate,
                            HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) return "redirect:/login";

        Bus bus = busService.getBusById(busId);
        if (bus == null) return "redirect:/searchBus";

        session.setAttribute("selectedBus", bus);
        session.setAttribute("travelDate", travelDate);
        model.addAttribute("bus", bus);
        model.addAttribute("travelDate", travelDate);
        return "passengerDetails";
    }
}