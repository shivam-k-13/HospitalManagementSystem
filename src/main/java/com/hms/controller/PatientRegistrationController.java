package com.hms.controller;

import com.hms.dto.PatientRegistrationDto;
import com.hms.entity.Patient;
import com.hms.entity.User;
import com.hms.enums.Role;
import com.hms.repository.UserRepository;
import com.hms.service.PatientService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/register")
public class PatientRegistrationController {

    private final UserRepository userRepository;
    private final PatientService patientService;
    private final PasswordEncoder passwordEncoder;

    public PatientRegistrationController(UserRepository userRepository,
                                         PatientService patientService,
                                         PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.patientService = patientService;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping("/patient")
    public String showPatientRegistrationForm(Model model) {
        model.addAttribute("patientRegistrationDto", new PatientRegistrationDto());
        return "register/patient-register";
    }

    @PostMapping("/patient/save")
    public String registerPatient(@ModelAttribute PatientRegistrationDto dto,
                                  Model model) {

        if (dto.getUsername() == null || dto.getUsername().isBlank()) {
            model.addAttribute("errorMessage", "Username is required.");
            model.addAttribute("patientRegistrationDto", dto);
            return "register/patient-register";
        }

        if (dto.getPassword() == null || dto.getPassword().isBlank()) {
            model.addAttribute("errorMessage", "Password is required.");
            model.addAttribute("patientRegistrationDto", dto);
            return "register/patient-register";
        }

        if (!dto.getPassword().equals(dto.getConfirmPassword())) {
            model.addAttribute("errorMessage", "Password and confirm password do not match.");
            model.addAttribute("patientRegistrationDto", dto);
            return "register/patient-register";
        }

        if (userRepository.findByUsername(dto.getUsername()).isPresent()) {
            model.addAttribute("errorMessage", "Username already exists. Please choose another username.");
            model.addAttribute("patientRegistrationDto", dto);
            return "register/patient-register";
        }

        User user = User.builder()
                .username(dto.getUsername())
                .password(passwordEncoder.encode(dto.getPassword()))
                .role(Role.PATIENT)
                .build();

        User savedUser = userRepository.save(user);

        Patient patient = new Patient();
        patient.setUser(savedUser);
        patient.setName(dto.getName());
        patient.setDateOfBirth(dto.getDateOfBirth());
        patient.setGender(dto.getGender());
        patient.setContactNumber(dto.getContactNumber());
        patient.setEmail(dto.getEmail());
        patient.setBloodGroup(dto.getBloodGroup());
        patient.setAddress(dto.getAddress());
        patient.setMedicalHistory(dto.getMedicalHistory());
        patient.setStatus("ACTIVE");

        patientService.savePatient(patient);

        return "redirect:/login?registered=true";
    }
}