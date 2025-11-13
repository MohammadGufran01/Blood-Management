package com.spring.bloodify.dao;

import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.User;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface DonationRequestRepository extends JpaRepository<DonationRequest, Long> {

    // Find all donations for a particular center
    List<DonationRequest> findByDonationCenterAndDonationCenterId(String donationCenter, Long donationCenterId);

    // Find donations for a particular donor
    List<DonationRequest> findByUserId(Long userId);
    
    List<DonationRequest> findByUser(User user);

	List<DonationRequest> findByDonationCenterId(Long id);
}
