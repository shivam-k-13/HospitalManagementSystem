package com.hms.service;

import com.hms.entity.Patient;

import java.util.List;
import java.util.Optional;

public interface PatientService {

    List<Patient> getAllPatients();

    Patient savePatient(Patient patient);

    Optional<Patient> getPatientById(Long patientId);

    Optional<Patient> getPatientByUsername(String username);

    Patient updatePatient(Long patientId, Patient patient);

    void deletePatient(Long patientId);

    long countPatients();
}