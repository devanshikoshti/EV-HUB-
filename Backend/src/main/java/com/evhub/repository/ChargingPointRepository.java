package com.evhub.repository;

import com.evhub.entity.ChargingPoint;
import org.springframework.data.jpa.repository.JpaRepository;

// Gives findAll(), findById() and save() without writing SQL
public interface ChargingPointRepository extends JpaRepository<ChargingPoint, Integer> {
}
