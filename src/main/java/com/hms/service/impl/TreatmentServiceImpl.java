package com.hms.service.impl;

import com.hms.entity.Appointment;
import com.hms.entity.Doctor;
import com.hms.entity.Patient;
import com.hms.entity.Treatment;
import com.hms.repository.AppointmentRepository;
import com.hms.repository.DoctorRepository;
import com.hms.repository.PatientRepository;
import com.hms.repository.TreatmentRepository;
import com.hms.service.TreatmentService;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class TreatmentServiceImpl implements TreatmentService {

    private final TreatmentRepository treatmentRepository;
    private final PatientRepository patientRepository;
    private final DoctorRepository doctorRepository;
    private final AppointmentRepository appointmentRepository;

    public TreatmentServiceImpl(TreatmentRepository treatmentRepository,
                                PatientRepository patientRepository,
                                DoctorRepository doctorRepository,
                                AppointmentRepository appointmentRepository) {
        this.treatmentRepository = treatmentRepository;
        this.patientRepository = patientRepository;
        this.doctorRepository = doctorRepository;
        this.appointmentRepository = appointmentRepository;
    }

    @Override
    public List<Treatment> getAllTreatments() {
        return treatmentRepository.findAll()
                .stream()
                .sorted(Comparator.comparing(Treatment::getTreatmentId).reversed())
                .toList();
    }

    @Override
    public List<Treatment> getTreatmentsByDoctorUsername(String username) {
        Optional<Doctor> doctorOptional = doctorRepository.findByUserUsername(username);

        if (doctorOptional.isEmpty()) {
            return List.of();
        }

        return treatmentRepository.findByDoctor(doctorOptional.get())
                .stream()
                .sorted(Comparator.comparing(Treatment::getTreatmentId).reversed())
                .toList();
    }

    @Override
    public List<Treatment> getTreatmentsByPatientUsername(String username) {
        Optional<Patient> patientOptional = patientRepository.findByUserUsername(username);

        if (patientOptional.isEmpty()) {
            return List.of();
        }

        return treatmentRepository.findByPatient(patientOptional.get())
                .stream()
                .sorted(Comparator.comparing(Treatment::getTreatmentId).reversed())
                .toList();
    }

    @Override
    public Treatment saveTreatment(Treatment treatment, Long patientId, Long doctorId, Long appointmentId) {

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        treatment.setPatient(patient);
        treatment.setDoctor(doctor);

        if (appointmentId != null && appointmentId > 0) {
            Appointment appointment = appointmentRepository.findById(appointmentId)
                    .orElseThrow(() -> new RuntimeException("Appointment not found with ID: " + appointmentId));
            treatment.setAppointment(appointment);
        }

        if (treatment.getProgressStatus() == null || treatment.getProgressStatus().isBlank()) {
            treatment.setProgressStatus("STARTED");
        }

        if (treatment.getStartDate() == null) {
            treatment.setStartDate(LocalDate.now());
        }

        return treatmentRepository.save(treatment);
    }

    @Override
    public Optional<Treatment> getTreatmentById(Long treatmentId) {
        return treatmentRepository.findById(treatmentId);
    }

    @Override
    public Treatment updateTreatment(Long treatmentId,
                                     Treatment updatedTreatment,
                                     Long patientId,
                                     Long doctorId,
                                     Long appointmentId) {

        Treatment existingTreatment = treatmentRepository.findById(treatmentId)
                .orElseThrow(() -> new RuntimeException("Treatment not found with ID: " + treatmentId));

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        existingTreatment.setPatient(patient);
        existingTreatment.setDoctor(doctor);

        if (appointmentId != null && appointmentId > 0) {
            Appointment appointment = appointmentRepository.findById(appointmentId)
                    .orElseThrow(() -> new RuntimeException("Appointment not found with ID: " + appointmentId));
            existingTreatment.setAppointment(appointment);
        } else {
            existingTreatment.setAppointment(null);
        }

        existingTreatment.setDiagnosis(updatedTreatment.getDiagnosis());
        existingTreatment.setTreatmentPlan(updatedTreatment.getTreatmentPlan());
        existingTreatment.setProgressStatus(updatedTreatment.getProgressStatus());
        existingTreatment.setStartDate(updatedTreatment.getStartDate());
        existingTreatment.setEndDate(updatedTreatment.getEndDate());
        existingTreatment.setRemarks(updatedTreatment.getRemarks());

        return treatmentRepository.save(existingTreatment);
    }

    @Override
    public void deleteTreatment(Long treatmentId) {
        treatmentRepository.deleteById(treatmentId);
    }

    @Override
    public long countTreatments() {
        return treatmentRepository.count();
    }
}