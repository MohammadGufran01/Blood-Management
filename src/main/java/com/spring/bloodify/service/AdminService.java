package com.spring.bloodify.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.bloodify.dao.BloodBankRepo;
import com.spring.bloodify.dao.DonorInterface;
import com.spring.bloodify.dao.HospitalRepo;
import com.spring.bloodify.dao.RecipientRepo;
import com.spring.bloodify.entities.BloodBank;
import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.Recipient;

@Service
public class AdminService {

	@Autowired
	private BloodBankRepo bloodbankRepo;

	@Autowired
	private DonorInterface donationReq;

	@Autowired
	private HospitalRepo hospital;

	@Autowired
	private RecipientRepo recipeintReop;

	// donation request
	public List<DonationRequest> getAllDonationRequest() {
		List<DonationRequest> all = donationReq.findAll();
		return all;
	}

	public Long totalDonor() {
		return donationReq.count();
	}

	// recipeint
	public List<Recipient> getAllRecipient() {
		List<Recipient> all = recipeintReop.findAll();
		return all;
	}

	public Long totalRecipient() {
		return recipeintReop.count();

	}

	// bloodBank
	public List<BloodBank> getAllBloodBank() {
		List<BloodBank> all = bloodbankRepo.findAll();
		return all;
	}

	public Long totalBloodBank() {
		return bloodbankRepo.count();

	}

	// hospital
	public List<Hospital> getAllHospital() {
		List<Hospital> all = hospital.findAll();
		return all;
	}

	public Long totalHospital() {
		return hospital.count();
		
	}

}
