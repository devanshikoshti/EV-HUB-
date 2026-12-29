package com.evhub.controller;

import com.evhub.entity.ChargingPoint;
import com.evhub.repository.ChargingPointRepository;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/admin/charging-points")
@CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
public class ChargingPointController {

    private final ChargingPointRepository repository;

    public ChargingPointController(ChargingPointRepository repository) {
        this.repository = repository;
    }

    // Show all charging points
    @GetMapping
    public List<ChargingPoint> getAll(HttpSession session) {
        checkAdmin(session);
        return repository.findAll();
    }

    // Verify one charging point
    @PutMapping("/{id}/verify")
    public String verify(@PathVariable Integer id, HttpSession session) {
        checkAdmin(session);
        return changeStatus(id, "verified");
    }

    // Reject one charging point
    @PutMapping("/{id}/reject")
    public String reject(@PathVariable Integer id, HttpSession session) {
        checkAdmin(session);
        return changeStatus(id, "rejected");
    }

    // Only a logged-in Admin may continue
    private void checkAdmin(HttpSession session) {
        if (session.getAttribute("admin") == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
        }
    }

    private String changeStatus(Integer id, String status) {
        ChargingPoint point = repository.findById(id).orElse(null);

        if (point == null) {
            return "Charging point not found";
        }
        if (!point.getVerifyStatus().equals("pending")) {
            return "Charging point is not pending";
        }

        point.setVerifyStatus(status);
        repository.save(point);
        return "Charging point " + status;
    }
}
