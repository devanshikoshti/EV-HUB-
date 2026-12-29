package com.evhub.entity;

import jakarta.persistence.*;

@Entity                                  // this class is a database table
@Table(name = "tbl_chargingpoints")      // the table name
public class ChargingPoint {

    @Id                                  // primary key
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "cp_id")
    private Integer cpId;

    @Column(name = "station_name")
    private String stationName;

    private String city;

    @Column(name = "verify_status")      // pending, verified, rejected
    private String verifyStatus;

    // Getters: to read values
    public Integer getCpId() { return cpId; }
    public String getStationName() { return stationName; }
    public String getCity() { return city; }
    public String getVerifyStatus() { return verifyStatus; }

    // Setter: only the status changes
    public void setVerifyStatus(String verifyStatus) {
        this.verifyStatus = verifyStatus;
    }
}