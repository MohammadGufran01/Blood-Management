package com.spring.bloodify.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.spring.bloodify.dao.DonationRequestRepository;
import com.spring.bloodify.dao.DonorInterface;
import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.User;

@Service
public class DonotionRequest {
	@Autowired
	private DonorInterface donationInter;
	
	@Autowired
	private DonationRequestRepository donoationRespsitory2;
	public List<DonationRequest> findDonationRequest() {
		donationInter.findAll();
		return null;
	}
	
	public List<DonationRequest> findByUserId(User user){
		List<DonationRequest> byUser = (List<DonationRequest>) donoationRespsitory2.findByUser(user);
		return byUser;
	}
	
	public List<DonationRequest> findByDonationCenterId(Long id){
		List<DonationRequest> byUser = (List<DonationRequest>) donoationRespsitory2.findByDonationCenterId(id);
		return byUser;
	}

	public void updateStatus(Long id, String status) {
		donationInter.updateDonationRequestById(id,status);
	}
	
}
