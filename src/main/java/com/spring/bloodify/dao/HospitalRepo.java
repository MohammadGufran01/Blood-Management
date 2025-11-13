package com.spring.bloodify.dao;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spring.bloodify.entities.Hospital;

public interface HospitalRepo extends JpaRepository<Hospital, Long> {

	Hospital findByUserId(Long id);
	

	List<Hospital> findByUserRole(String role);
	

}
