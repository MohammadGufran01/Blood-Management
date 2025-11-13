package com.spring.bloodify.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;

import com.spring.bloodify.dao.BloodBankRepo;
import com.spring.bloodify.entities.BloodBank;

@Service
public class BloodBankService {
	
	@Autowired
	private BloodBankRepo bloodBankRepo;
	
	public String bloodBank(Model model ) {
		
		return null;
	}

	public List<BloodBank> getAllBloodBank() {
		List<BloodBank> allBloodBank = bloodBankRepo.findAll();
		

		return allBloodBank;
	}

}
