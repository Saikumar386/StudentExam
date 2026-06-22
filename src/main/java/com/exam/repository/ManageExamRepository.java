package com.exam.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.exam.entity.ManageExam;

public interface ManageExamRepository extends JpaRepository<ManageExam, Long> {

}
