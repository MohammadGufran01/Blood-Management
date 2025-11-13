package com.spring.bloodify.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spring.bloodify.entities.BloodBank;

public interface BloodBankRepo  extends JpaRepository<BloodBank, Long>{

	BloodBank findByUserId(Long id);
	
}
