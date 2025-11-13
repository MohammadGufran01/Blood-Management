package com.spring.bloodify.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spring.bloodify.entities.DonationRequest;

public interface DonorInterface  extends JpaRepository<DonationRequest, Long>{

}
