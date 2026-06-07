package com.hms.service.impl;

import com.hms.entity.Appointment;
import com.hms.entity.Doctor;
import com.hms.entity.Patient;
import com.hms.repository.AppointmentRepository;
import com.hms.repository.DoctorRepository;
import com.hms.repository.PatientRepository;
import com.hms.service.AppointmentService;
import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class AppointmentServiceImpl implements AppointmentService {

    private final AppointmentRepository appointmentRepository;
    private final PatientRepository patientRepository;
    private final DoctorRepository doctorRepository;

    public AppointmentServiceImpl(AppointmentRepository appointmentRepository,
                                  PatientRepository patientRepository,
                                  DoctorRepository doctorRepository) {
        this.appointmentRepository = appointmentRepository;
        this.patientRepository = patientRepository;
        this.doctorRepository = doctorRepository;
    }

    @Override
    public List<Appointment> getAllAppointments() {
        return appointmentRepository.findAll()
                .stream()
                .sorted(Comparator.comparing(Appointment::getAppointmentId).reversed())
                .toList();
    }

    @Override
    public List<Appointment> getAppointmentsByDoctorUsername(String username) {
        Optional<Doctor> doctorOptional = doctorRepository.findByUserUsername(username);

        if (doctorOptional.isEmpty()) {
            return List.of();
        }

        return appointmentRepository.findByDoctor(doctorOptional.get())
                .stream()
                .sorted(Comparator.comparing(Appointment::getAppointmentId).reversed())
                .toList();
    }

    @Override
    public List<Appointment> getAppointmentsByPatientUsername(String username) {
        Optional<Patient> patientOptional = patientRepository.findByUserUsername(username);

        if (patientOptional.isEmpty()) {
            return List.of();
        }

        return appointmentRepository.findByPatient(patientOptional.get())
                .stream()
                .sorted(Comparator.comparing(Appointment::getAppointmentId).reversed())
                .toList();
    }

    @Override
    public Appointment saveAppointment(Appointment appointment, Long patientId, Long doctorId) {

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        appointment.setPatient(patient);
        appointment.setDoctor(doctor);

        if (appointment.getStatus() == null || appointment.getStatus().isBlank()) {
            appointment.setStatus("CONFIRMED");
        }

        return appointmentRepository.save(appointment);
    }

    @Override
    public Optional<Appointment> getAppointmentById(Long appointmentId) {
        return appointmentRepository.findById(appointmentId);
    }

    @Override
    public Appointment updateAppointment(Long appointmentId,
                                         Appointment updatedAppointment,
                                         Long patientId,
                                         Long doctorId) {

        Appointment existingAppointment = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new RuntimeException("Appointment not found with ID: " + appointmentId));

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        existingAppointment.setPatient(patient);
        existingAppointment.setDoctor(doctor);
        existingAppointment.setAppointmentDate(updatedAppointment.getAppointmentDate());
        existingAppointment.setTimeSlot(updatedAppointment.getTimeSlot());
        existingAppointment.setStatus(updatedAppointment.getStatus());
        existingAppointment.setReason(updatedAppointment.getReason());

        return appointmentRepository.save(existingAppointment);
    }

    @Override
    public void deleteAppointment(Long appointmentId) {
        appointmentRepository.deleteById(appointmentId);
    }

    @Override
    public long countAppointments() {
        return appointmentRepository.count();
    }
}