package com.exam.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.exam.entity.CodingQuestions;

public interface CodingRepository extends JpaRepository<CodingQuestions, Long> {
	List<CodingQuestions> findByLanguageName(String languageName);
}
