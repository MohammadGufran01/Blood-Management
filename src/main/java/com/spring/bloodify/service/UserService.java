package com.spring.bloodify.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.spring.bloodify.dao.MyRepository;
import com.spring.bloodify.entities.BloodBank;
import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.Recipient;
import com.spring.bloodify.entities.User;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

@Component
public class UserService {
	
	@Autowired
	private MyRepository myReps;
	
	@PersistenceContext
	private EntityManager entityManager;

	public User createUser(User user) {
		User savedUser = myReps.save(user);
		return savedUser;
	}

	public User userLoginAuth(String email, String password) {
		
		User byEmailAndPassword =null;
		try {
			 byEmailAndPassword = myReps.findByEmailAndPassword(email, password);
			if (byEmailAndPassword == null) {
				return null;
			}
			if (!byEmailAndPassword.getEmail().equals(email) && !byEmailAndPassword.getPassword().equals(password)) {
				return null;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return byEmailAndPassword;
	}
	
	// donar request started
	@Transactional
	public DonationRequest createDonorRequest(DonationRequest donorRequest) {
		DonationRequest dr  = entityManager.merge(donorRequest); 
		if(dr ==null) {
			return null;
		}
		return dr; 
	}
	
	@Transactional
	public Recipient createRecipeintRequest(Recipient request) {
		Recipient rp = entityManager.merge(request);
		return rp;
	}
	// hosptial service layer
	@Transactional
	public Hospital createHospital(Hospital hospital){
		Hospital saveHospital = entityManager.merge(hospital);
		return saveHospital;
	}
	
	
	// blood bank 
	@Transactional
	public BloodBank createBloodBank(BloodBank bloodbank) {
		BloodBank bloodBank = entityManager.merge(bloodbank);
		return bloodBank;
	}

}
