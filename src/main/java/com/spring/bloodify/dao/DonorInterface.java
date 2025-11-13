package com.spring.bloodify.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

import com.spring.bloodify.entities.DonationRequest;

import jakarta.transaction.Transactional;

public interface DonorInterface  extends JpaRepository<DonationRequest, Long>{
	@Modifying
	@Transactional
	@Query("update DonationRequest d set d.status = :status where d.id = :id")
	void updateDonationRequestById(Long id, String status);

}
