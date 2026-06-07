package com.hms.service.impl;

import com.hms.entity.Patient;
import com.hms.repository.PatientRepository;
import com.hms.service.PatientService;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class PatientServiceImpl implements PatientService {

    private final PatientRepository patientRepository;

    public PatientServiceImpl(PatientRepository patientRepository) {
        this.patientRepository = patientRepository;
    }

    @Override
    public List<Patient> getAllPatients() {
        return patientRepository.findAll()
                .stream()
                .sorted(Comparator.comparing(Patient::getPatientId).reversed())
                .toList();
    }

    @Override
    public Patient savePatient(Patient patient) {

        if (patient.getStatus() == null || patient.getStatus().isBlank()) {
            patient.setStatus("ACTIVE");
        }

        if (patient.getRegisteredDate() == null) {
            patient.setRegisteredDate(LocalDate.now());
        }

        return patientRepository.save(patient);
    }

    @Override
    public Optional<Patient> getPatientById(Long patientId) {
        return patientRepository.findById(patientId);
    }

    @Override
    public Optional<Patient> getPatientByUsername(String username) {
        return patientRepository.findByUserUsername(username);
    }

    @Override
    public Patient updatePatient(Long patientId, Patient updatedPatient) {

        Patient existingPatient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        existingPatient.setName(updatedPatient.getName());
        existingPatient.setDateOfBirth(updatedPatient.getDateOfBirth());
        existingPatient.setGender(updatedPatient.getGender());
        existingPatient.setContactNumber(updatedPatient.getContactNumber());
        existingPatient.setEmail(updatedPatient.getEmail());
        existingPatient.setBloodGroup(updatedPatient.getBloodGroup());
        existingPatient.setAddress(updatedPatient.getAddress());
        existingPatient.setMedicalHistory(updatedPatient.getMedicalHistory());
        existingPatient.setStatus(updatedPatient.getStatus());
        existingPatient.setRegisteredDate(updatedPatient.getRegisteredDate());

        return patientRepository.save(existingPatient);
    }

    @Override
    public void deletePatient(Long patientId) {
        patientRepository.deleteById(patientId);
    }

    @Override
    public long countPatients() {
        return patientRepository.count();
    }
}
