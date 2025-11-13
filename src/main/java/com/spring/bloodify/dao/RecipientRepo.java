package com.spring.bloodify.dao;

import org.springframework.data.jpa.repository.JpaRepository;

import com.spring.bloodify.entities.Recipient;

public interface RecipientRepo extends JpaRepository<Recipient, Long>{

}
