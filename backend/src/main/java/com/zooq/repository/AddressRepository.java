package com.zooq.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.zooq.modal.Address;
import com.zooq.modal.User;

public interface AddressRepository extends JpaRepository<Address, Long> {
    @Query("SELECT a FROM Address a WHERE a.user = :user AND a.streetAddress = :streetAddress AND a.city = :city AND a.zipCode = :zipCode")
    Address findByUserAndAddressDetails(User user, String streetAddress, String city, String zipCode);
}
