package com.hms.service;

import com.hms.entity.Appointment;

import java.util.List;
import java.util.Optional;

public interface AppointmentService {

    List<Appointment> getAllAppointments();

    List<Appointment> getAppointmentsByDoctorUsername(String username);

    List<Appointment> getAppointmentsByPatientUsername(String username);

    Appointment saveAppointment(Appointment appointment, Long patientId, Long doctorId);

    Optional<Appointment> getAppointmentById(Long appointmentId);

    Appointment updateAppointment(Long appointmentId, Appointment appointment, Long patientId, Long doctorId);

    void deleteAppointment(Long appointmentId);

    long countAppointments();
}