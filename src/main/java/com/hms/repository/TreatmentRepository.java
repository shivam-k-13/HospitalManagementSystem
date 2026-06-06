package com.hms.repository;

import com.hms.entity.Doctor;
import com.hms.entity.Patient;
import com.hms.entity.Treatment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface TreatmentRepository extends JpaRepository<Treatment, Long> {

    List<Treatment> findByPatient(Patient patient);

    List<Treatment> findByDoctor(Doctor doctor);

    List<Treatment> findByProgressStatusIgnoreCase(String progressStatus);
}