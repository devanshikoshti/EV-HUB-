-- EV Hub test data (all values are fake)
-- IDs start at 101 so they do not clash with rows you added by hand.
-- ON DUPLICATE KEY UPDATE leaves existing rows unchanged, so you can run this again.
-- Other errors (missing value, wrong enum) are still shown.
-- Passwords are placeholders: these accounts cannot be used to log in.
USE ev_hub;

INSERT INTO tbl_member (member_id, full_name, email, phone_no, password,
  address, city, state, pincode, security_ques, security_ans) VALUES
(101,'Neha Shah','neha@seed.com','9100000001','dummy','Test address','Ahmedabad','Gujarat','380009','Pet name?','dummy'),
(102,'Karan Mehta','karan@seed.com','9100000002','dummy','Test address','Surat','Gujarat','395007','Pet name?','dummy'),
(103,'Priya Joshi','priya@seed.com','9100000003','dummy','Test address','Vadodara','Gujarat','390007','Pet name?','dummy')
ON DUPLICATE KEY UPDATE member_id = member_id;

INSERT INTO tbl_cpo (cpo_id, owner_name, email, phone_no, password, address,
  city, state, pincode, id_proof_type, id_proof_num, id_proof_doc, security_ques, security_ans) VALUES
(101,'Sunil Desai','sunil@seed.com','9200000001','dummy','Test address','Ahmedabad','Gujarat','380054','pan','TESTID001','test.pdf','Pet name?','dummy'),
(102,'Meera Trivedi','meera@seed.com','9200000002','dummy','Test address','Surat','Gujarat','395009','pan','TESTID002','test.pdf','Pet name?','dummy')
ON DUPLICATE KEY UPDATE cpo_id = cpo_id;

INSERT INTO tbl_vehicles (vehicle_id, member_id, vehicle_type, brand, model,
  manufacture_year, battery_capacity_kwh, charging_port_type, odometer_reading,
  num_of_owners, home_charging_time, price, city, verify_status) VALUES
(101,101,'scooter','Ather','450X',2024,3.70,'AC',4000,1,5.00,90000,'Ahmedabad','pending'),
(102,102,'car','MG','ZS EV',2022,50.30,'CCS2',30000,2,9.00,1400000,'Surat','approved'),
(103,103,'car','Tata','Tiago EV',2023,24.00,'CCS2',12000,1,7.00,700000,'Vadodara','sold'),
(104,101,'bike','Revolt','RV400',2023,3.24,'AC',8000,1,4.50,85000,'Ahmedabad','pending')
ON DUPLICATE KEY UPDATE vehicle_id = vehicle_id;

INSERT INTO tbl_chargingpoints (cp_id, cpo_id, station_name, latitude, longitude,
  address, city, pincode, consumer_num, bill_owner_name, electricity_bil_url,
  charger_brand, serial_num, connector_type, power_kwh, verify_status) VALUES
(101,101,'Navrangpura Charger',23.036500,72.561100,'Navrangpura','Ahmedabad','380009','TEST101','Test Owner','test.pdf','Tata Power','SN101','CCS2',30.00,'pending'),
(102,102,'Adajan Charger',21.195900,72.793300,'Adajan','Surat','395009','TEST102','Test Owner','test.pdf','Statiq','SN102','Type 2',22.00,'verified')
ON DUPLICATE KEY UPDATE cp_id = cp_id;

INSERT INTO tbl_vehi_pay (payment_id, vehicle_id, buyer_id, seller_id, amount,
  payment_mode, transaction_id, payment_status) VALUES
(101,103,101,103,700000,'net banking','TEST_TXN_101','success')
ON DUPLICATE KEY UPDATE payment_id = payment_id;

INSERT INTO tbl_wishlist (wishlist_id, member_id, vehicle_id) VALUES
(101,101,102)
ON DUPLICATE KEY UPDATE wishlist_id = wishlist_id;

INSERT INTO tbl_complaint (complaint_id, member_id, cpo_id, subject, description, status) VALUES
(101,102,NULL,'Listing not visible','My vehicle is not showing.','open'),
(102,NULL,101,'Verification delay','My charging point is still pending.','open')
ON DUPLICATE KEY UPDATE complaint_id = complaint_id;

INSERT INTO tbl_feedback (feedback_id, member_id, cpo_id, ratings, comments) VALUES
(101,101,NULL,5,'Easy to use'),
(102,NULL,102,4,'Good platform for operators')
ON DUPLICATE KEY UPDATE feedback_id = feedback_id;
