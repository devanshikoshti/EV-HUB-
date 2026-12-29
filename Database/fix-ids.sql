USE ev_hub;

ALTER TABLE tbl_member MODIFY member_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_cpo MODIFY cpo_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_vehicles MODIFY vehicle_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_vehicle_img MODIFY vehi_img_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_vehi_pay MODIFY payment_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_chargingpoints MODIFY cp_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_cp_img MODIFY cp_img_id INT NOT NULL AUTO_INCREMENT;
ALTER TABLE tbl_wishlist MODIFY wishlist_id INT NOT NULL AUTO_INCREMENT;

-- A wishlist must know which member saved the vehicle
ALTER TABLE tbl_wishlist ADD COLUMN member_id INT NOT NULL AFTER wishlist_id;
