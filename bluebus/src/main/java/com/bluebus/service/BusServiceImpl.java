package com.bluebus.service;

import com.bluebus.dao.BusDao;
import com.bluebus.entity.Bus;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BusServiceImpl implements BusService {

    @Autowired
    private BusDao busDao;

    @Override
    public List<Bus> searchBuses(String fromCity, String toCity, String travelDate) {
        return busDao.searchBuses(fromCity, toCity, travelDate);
    }

    @Override
    public Bus getBusById(int id) {
        return busDao.getBusById(id);
    }
}