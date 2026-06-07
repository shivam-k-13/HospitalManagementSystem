package com.hms.service;

import com.hms.entity.Treatment;

import java.util.List;
import java.util.Optional;

public interface TreatmentService {

    List<Treatment> getAllTreatments();

    List<Treatment> getTreatmentsByDoctorUsername(String username);

    List<Treatment> getTreatmentsByPatientUsername(String username);

    Treatment saveTreatment(Treatment treatment, Long patientId, Long doctorId, Long appointmentId);

    Optional<Treatment> getTreatmentById(Long treatmentId);

    Treatment updateTreatment(Long treatmentId, Treatment treatment, Long patientId, Long doctorId, Long appointmentId);

    void deleteTreatment(Long treatmentId);

    long countTreatments();
}