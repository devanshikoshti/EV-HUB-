package com.evhub.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;

@RestController
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
public class AdminController {

    @Value("${admin.email}")       // read from application.properties
    private String adminEmail;

    @Value("${admin.password}")
    private String adminPassword;

    @PostMapping("/api/admin/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session) {

        if (email.equals(adminEmail) && password.equals(adminPassword)) {
            session.setAttribute("admin", true);  // remember the login
            return "success";
        }
        return "Wrong email or password";
    }

    @PostMapping("/api/admin/logout")
    public String logout(HttpSession session) {
        session.invalidate();                     // forget the login
        return "Logged out";
    }
}
