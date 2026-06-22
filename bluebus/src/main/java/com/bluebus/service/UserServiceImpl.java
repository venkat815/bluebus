package com.bluebus.service;

import com.bluebus.dao.UserDao;
import com.bluebus.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Override
    public String loginUser(String username, String password) {
        User user = userDao.findByUsername(username);
        if (user != null && user.getPassword().equals(password)) {
            return "success";
        }
        return "fail";
    }

    @Override
    public String registerUser(String username, String password) {
        if (userDao.existsByUsername(username)) {
            return "username_taken";
        }
        return "registered";
    }

    public String registerUser(User user) {
        if (userDao.existsByUsername(user.getUsername())) {
            return "username_taken";
        }
        if (userDao.existsByEmail(user.getEmail())) {
            return "email_taken";
        }
        userDao.saveUser(user);
        return "success";
    }

    public User getUserByUsername(String username) {
        return userDao.findByUsername(username);
    }
}