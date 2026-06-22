package com.bluebus.service;

import com.bluebus.entity.Bus;
import java.util.List;

public interface BusService {
    List<Bus> searchBuses(String fromCity, String toCity, String travelDate);
    Bus getBusById(int id);
}