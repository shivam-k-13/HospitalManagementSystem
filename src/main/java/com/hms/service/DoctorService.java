package com.hms.service;

import com.hms.entity.Doctor;

import java.util.List;
import java.util.Optional;

public interface DoctorService {

    List<Doctor> getAllDoctors();

    Doctor saveDoctor(Doctor doctor);

    Optional<Doctor> getDoctorById(Long doctorId);

    Optional<Doctor> getDoctorByUsername(String username);

    Doctor updateDoctor(Long doctorId, Doctor doctor);

    void deleteDoctor(Long doctorId);

    long countDoctors();
}