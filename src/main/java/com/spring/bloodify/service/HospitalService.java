package com.spring.bloodify.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.bloodify.dao.HospitalRepo;
import com.spring.bloodify.entities.BloodBank;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.User;
@Service
public class HospitalService {
	
	@Autowired
	private HospitalRepo hospitalRepo;
	
	public List<Hospital> findAllHospital(){
		List<Hospital> allHospital = hospitalRepo.findAll();
		return allHospital;
	}
	public Hospital findByUserId(long userid) {
		Hospital hospital = hospitalRepo.findByUserId(userid);
		if(hospital==null) {
			return null;
		}
		return hospital;
	}
}
