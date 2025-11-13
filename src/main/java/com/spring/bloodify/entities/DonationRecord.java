package com.spring.bloodify.entities;

import jakarta.persistence.*;
import jakarta.validation.constraints.Min;
import java.time.LocalDateTime;

@Entity
@Table(name = "donation_records")
public class DonationRecord {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	// Donor who donates
	@ManyToOne(optional = false)
	@JoinColumn(name = "donor_id", nullable = false)
	private DonationRequest donor;

	// Donation made to a hospital (optional)
	@ManyToOne
	@JoinColumn(name = "hospital_id")
	private Hospital hospital;

	// Donation made to a blood bank (optional)
	@ManyToOne
	@JoinColumn(name = "blood_bank_id")
	private BloodBank bloodBank;

	// Blood group of donated blood
	@Column(nullable = false)
	private String bloodGroup;
	
	@Min(1)
	private Integer units;

	private LocalDateTime donationDate = LocalDateTime.now();

	// Donation status as String (e.g., "PENDING", "COMPLETED", "REJECTED")
	@Column(nullable = false)
	private String status = "PENDING";

	// Constructors
	public DonationRecord() {
	}

	public DonationRecord(DonationRequest donor, Hospital hospital, BloodBank bloodBank, String bloodGroup, Integer units) {
		this.donor = donor;
		this.hospital = hospital;
		this.bloodBank = bloodBank;
		this.bloodGroup = bloodGroup;
		this.units = units;
		this.donationDate = LocalDateTime.now();
		this.status = "PENDING";
	}

	// Getters & Setters
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public DonationRequest getDonor() {
		return donor;
	}

	public void setDonor(DonationRequest donor) {
		this.donor = donor;
	}

	public Hospital getHospital() {
		return hospital;
	}

	public void setHospital(Hospital hospital) {
		this.hospital = hospital;
	}

	public BloodBank getBloodBank() {
		return bloodBank;
	}

	public void setBloodBank(BloodBank bloodBank) {
		this.bloodBank = bloodBank;
	}

	public String getBloodGroup() {
		return bloodGroup;
	}

	public void setBloodGroup(String bloodGroup) {
		this.bloodGroup = bloodGroup;
	}

	public Integer getUnits() {
		return units;
	}

	public void setUnits(Integer units) {
		this.units = units;
	}

	public LocalDateTime getDonationDate() {
		return donationDate;
	}

	public void setDonationDate(LocalDateTime donationDate) {
		this.donationDate = donationDate;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
}
