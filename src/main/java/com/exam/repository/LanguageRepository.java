package com.exam.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.exam.entity.Language;

public interface LanguageRepository extends JpaRepository<Language, Long> {
	
}