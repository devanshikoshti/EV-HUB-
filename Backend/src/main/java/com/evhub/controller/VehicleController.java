package com.evhub.controller;

import com.evhub.entity.Vehicle;
import com.evhub.repository.VehicleRepository;
import java.util.List;
import org.springframework.web.bind.annotation.*;

@RestController                                   // this class handles requests and returns data
@RequestMapping("/api/admin/vehicles")            // common URL for all methods below
@CrossOrigin(origins = "http://localhost:5173")   // allow our React app to call this
public class VehicleController {

    private final VehicleRepository repository;

    // Constructor: Spring passes the repository in automatically
    public VehicleController(VehicleRepository repository) {
        this.repository = repository;
    }

    // GET request: show all vehicles
    @GetMapping
    public List<Vehicle> getAll() {
        return repository.findAll();
    }

    // PUT request: approve one vehicle. {id} comes from the URL
    @PutMapping("/{id}/approve")
    public String approve(@PathVariable Integer id) {
        return changeStatus(id, "approved");
    }

    // PUT request: reject one vehicle
    @PutMapping("/{id}/reject")
    public String reject(@PathVariable Integer id) {
        return changeStatus(id, "rejected");
    }

    // Common method used by approve and reject, so code is not repeated
    private String changeStatus(Integer id, String status) {

        // Find the vehicle; give null if the ID does not exist
        Vehicle vehicle = repository.findById(id).orElse(null);

        if (vehicle == null) {
            return "Vehicle not found";
        }

        // Only a pending vehicle can be approved or rejected
        if (!vehicle.getVerifyStatus().equals("pending")) {
            return "Vehicle is not pending";
        }

        vehicle.setVerifyStatus(status);  // change the status
        repository.save(vehicle);         // save it in the database
        return "Vehicle " + status;
    }
}
