package com.evhub.entity;

import jakarta.persistence.*;       // tools to connect a class with a table
import java.math.BigDecimal;        // exact number type, used for money

@Entity                             // this class represents a database table
@Table(name = "tbl_vehicles")       // the table's name in MySQL
public class Vehicle {

    @Id                             // primary key
    @GeneratedValue(strategy = GenerationType.IDENTITY)  // MySQL creates the ID
    @Column(name = "vehicle_id")    // column name in the table
    private Integer vehicleId;

    // These names match the column names, so @Column is not needed
    private String brand;
    private String model;
    private BigDecimal price;
    private String city;

    @Column(name = "verify_status") // pending, approved, rejected, etc.
    private String verifyStatus;

    // Getters: let other classes read the private values
    public Integer getVehicleId() { return vehicleId; }
    public String getBrand() { return brand; }
    public String getModel() { return model; }
    public BigDecimal getPrice() { return price; }
    public String getCity() { return city; }
    public String getVerifyStatus() { return verifyStatus; }

    // Setter: only the status needs to change
    public void setVerifyStatus(String verifyStatus) {
        this.verifyStatus = verifyStatus;
    }
}
