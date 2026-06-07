package com.hms.service.impl;

import com.hms.entity.Doctor;
import com.hms.repository.DoctorRepository;
import com.hms.service.DoctorService;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class DoctorServiceImpl implements DoctorService {

    private final DoctorRepository doctorRepository;

    public DoctorServiceImpl(DoctorRepository doctorRepository) {
        this.doctorRepository = doctorRepository;
    }

    @Override
    public List<Doctor> getAllDoctors() {
        return doctorRepository.findAll()
                .stream()
                .sorted(Comparator.comparing(Doctor::getDoctorId).reversed())
                .toList();
    }

    @Override
    public Doctor saveDoctor(Doctor doctor) {

        if (doctor.getStatus() == null || doctor.getStatus().isBlank()) {
            doctor.setStatus("ACTIVE");
        }

        if (doctor.getJoiningDate() == null) {
            doctor.setJoiningDate(LocalDate.now());
        }

        return doctorRepository.save(doctor);
    }

    @Override
    public Optional<Doctor> getDoctorById(Long doctorId) {
        return doctorRepository.findById(doctorId);
    }

    @Override
    public Optional<Doctor> getDoctorByUsername(String username) {
        return doctorRepository.findByUserUsername(username);
    }

    @Override
    public Doctor updateDoctor(Long doctorId, Doctor updatedDoctor) {

        Doctor existingDoctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        existingDoctor.setUser(updatedDoctor.getUser());
        existingDoctor.setName(updatedDoctor.getName());
        existingDoctor.setSpecialization(updatedDoctor.getSpecialization());
        existingDoctor.setContactNumber(updatedDoctor.getContactNumber());
        existingDoctor.setEmail(updatedDoctor.getEmail());
        existingDoctor.setAvailabilitySchedule(updatedDoctor.getAvailabilitySchedule());
        existingDoctor.setSalary(updatedDoctor.getSalary());
        existingDoctor.setStatus(updatedDoctor.getStatus());
        existingDoctor.setJoiningDate(updatedDoctor.getJoiningDate());

        return doctorRepository.save(existingDoctor);
    }

    @Override
    public void deleteDoctor(Long doctorId) {
        doctorRepository.deleteById(doctorId);
    }

    @Override
    public long countDoctors() {
        return doctorRepository.count();
    }
}