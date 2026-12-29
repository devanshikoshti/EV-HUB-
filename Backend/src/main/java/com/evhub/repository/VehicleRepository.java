package com.evhub.repository;

import com.evhub.entity.Vehicle;
import org.springframework.data.jpa.repository.JpaRepository;

// The repository talks to the database.
// JpaRepository already gives findAll(), findById() and save(),
// so we do not write any SQL here.
// <Vehicle, Integer> means: table class is Vehicle, ID type is Integer.
public interface VehicleRepository extends JpaRepository<Vehicle, Integer> {
}
