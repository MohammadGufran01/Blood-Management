package com.spring.bloodify.entities;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;
import java.time.LocalDateTime;

//
//@Entity
//@Table(name = "blood_inventory",
//       uniqueConstraints = {@UniqueConstraint(columnNames = {"blood_bank_id", "blood_group"})})
public class BloodInventory {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@ManyToOne(optional = false)
	@JoinColumn(name = "blood_bank_id")
	private BloodBank bloodBank;

	@NotNull
	@Enumerated(EnumType.STRING)
	@Column(name = "blood_group")
	private String bloodGroup;

	/**
	 * Represent units (e.g., integer units, or if you want ml use Integer and
	 * define semantics)
	 */
	private Integer quantity = 0;

	private LocalDateTime lastUpdated = LocalDateTime.now();

	public BloodInventory() {
	}

	// getters & setters
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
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

	public Integer getQuantity() {
		return quantity;
	}

	public void setQuantity(Integer quantity) {
		this.quantity = quantity;
	}

	public LocalDateTime getLastUpdated() {
		return lastUpdated;
	}

	public void setLastUpdated(LocalDateTime lastUpdated) {
		this.lastUpdated = lastUpdated;
	}
}
