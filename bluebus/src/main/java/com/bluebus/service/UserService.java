package com.bluebus.service;

public interface UserService {

    String loginUser(String username, String password);

    String registerUser(String username, String password);
}