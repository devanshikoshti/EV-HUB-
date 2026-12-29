package com.evhub.controller;

import com.evhub.entity.Vehicle;
import com.evhub.repository.VehicleRepository;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/admin/vehicles")
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
public class VehicleController {

    private final VehicleRepository repository;

    public VehicleController(VehicleRepository repository) {
        this.repository = repository;
    }

    // Show all vehicles
    @GetMapping
    public List<Vehicle> getAll(HttpSession session) {
        checkAdmin(session);
        return repository.findAll();
    }

    // Approve one vehicle
    @PutMapping("/{id}/approve")
    public String approve(@PathVariable Integer id, HttpSession session) {
        checkAdmin(session);
        return changeStatus(id, "approved");
    }

    // Reject one vehicle
    @PutMapping("/{id}/reject")
    public String reject(@PathVariable Integer id, HttpSession session) {
        checkAdmin(session);
        return changeStatus(id, "rejected");
    }

    // Stop here with "401 not logged in" if there is no Admin login
    private void checkAdmin(HttpSession session) {
        if (session.getAttribute("admin") == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
        }
    }

    private String changeStatus(Integer id, String status) {
        Vehicle vehicle = repository.findById(id).orElse(null);

        if (vehicle == null) {
            return "Vehicle not found";
        }
        if (!vehicle.getVerifyStatus().equals("pending")) {
            return "Vehicle is not pending";
        }

        vehicle.setVerifyStatus(status);
        repository.save(vehicle);
        return "Vehicle " + status;
    }
}
