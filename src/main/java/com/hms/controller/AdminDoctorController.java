package com.hms.controller;

import com.hms.entity.Doctor;
import com.hms.entity.User;
import com.hms.enums.Role;
import com.hms.repository.UserRepository;
import com.hms.service.DoctorService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/doctors")
public class AdminDoctorController {

    private final DoctorService doctorService;
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public AdminDoctorController(DoctorService doctorService,
                                 UserRepository userRepository,
                                 PasswordEncoder passwordEncoder) {
        this.doctorService = doctorService;
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping
    public String listDoctors(Model model) {
        model.addAttribute("doctors", doctorService.getAllDoctors());
        return "admin/doctors/list";
    }

    @GetMapping("/new")
    public String showAddDoctorForm(Model model) {
        model.addAttribute("doctor", new Doctor());
        model.addAttribute("pageTitle", "Add Doctor");
        model.addAttribute("formAction", "/admin/doctors/save");
        model.addAttribute("currentDoctorUsername", "");
        return "admin/doctors/form";
    }

    @PostMapping("/save")
    public String saveDoctor(@ModelAttribute Doctor doctor,
                             @RequestParam(required = false) String doctorUsername,
                             @RequestParam(required = false) String doctorPassword,
                             Model model) {

        if (doctorUsername != null && !doctorUsername.isBlank()) {

            if (doctorPassword == null || doctorPassword.isBlank()) {
                model.addAttribute("doctor", doctor);
                model.addAttribute("pageTitle", "Add Doctor");
                model.addAttribute("formAction", "/admin/doctors/save");
                model.addAttribute("currentDoctorUsername", doctorUsername);
                model.addAttribute("errorMessage", "Password is required when creating a doctor login.");
                return "admin/doctors/form";
            }

            if (userRepository.findByUsername(doctorUsername).isPresent()) {
                model.addAttribute("doctor", doctor);
                model.addAttribute("pageTitle", "Add Doctor");
                model.addAttribute("formAction", "/admin/doctors/save");
                model.addAttribute("currentDoctorUsername", doctorUsername);
                model.addAttribute("errorMessage", "Username already exists. Please choose another username.");
                return "admin/doctors/form";
            }

            User user = User.builder()
                    .username(doctorUsername)
                    .password(passwordEncoder.encode(doctorPassword))
                    .role(Role.DOCTOR)
                    .build();

            User savedUser = userRepository.save(user);
            doctor.setUser(savedUser);
        }

        doctorService.saveDoctor(doctor);
        return "redirect:/admin/doctors";
    }

    @GetMapping("/edit/{doctorId}")
    public String showEditDoctorForm(@PathVariable Long doctorId, Model model) {

        Doctor doctor = doctorService.getDoctorById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        String currentDoctorUsername = "";

        if (doctor.getUser() != null) {
            currentDoctorUsername = doctor.getUser().getUsername();
        }

        model.addAttribute("doctor", doctor);
        model.addAttribute("pageTitle", "Edit Doctor");
        model.addAttribute("formAction", "/admin/doctors/update/" + doctorId);
        model.addAttribute("currentDoctorUsername", currentDoctorUsername);

        return "admin/doctors/form";
    }

    @PostMapping("/update/{doctorId}")
    public String updateDoctor(@PathVariable Long doctorId,
                               @ModelAttribute Doctor doctor,
                               @RequestParam(required = false) String doctorUsername,
                               @RequestParam(required = false) String doctorPassword,
                               Model model) {

        Doctor existingDoctor = doctorService.getDoctorById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        User linkedUser = existingDoctor.getUser();

        if (doctorUsername != null && !doctorUsername.isBlank()) {

            if (linkedUser == null) {

                if (doctorPassword == null || doctorPassword.isBlank()) {
                    model.addAttribute("doctor", doctor);
                    model.addAttribute("pageTitle", "Edit Doctor");
                    model.addAttribute("formAction", "/admin/doctors/update/" + doctorId);
                    model.addAttribute("currentDoctorUsername", doctorUsername);
                    model.addAttribute("errorMessage", "Password is required when creating a doctor login.");
                    return "admin/doctors/form";
                }

                if (userRepository.findByUsername(doctorUsername).isPresent()) {
                    model.addAttribute("doctor", doctor);
                    model.addAttribute("pageTitle", "Edit Doctor");
                    model.addAttribute("formAction", "/admin/doctors/update/" + doctorId);
                    model.addAttribute("currentDoctorUsername", doctorUsername);
                    model.addAttribute("errorMessage", "Username already exists. Please choose another username.");
                    return "admin/doctors/form";
                }

                User user = User.builder()
                        .username(doctorUsername)
                        .password(passwordEncoder.encode(doctorPassword))
                        .role(Role.DOCTOR)
                        .build();

                linkedUser = userRepository.save(user);
            } else {

                if (!linkedUser.getUsername().equals(doctorUsername)) {
                    if (userRepository.findByUsername(doctorUsername).isPresent()) {
                        model.addAttribute("doctor", doctor);
                        model.addAttribute("pageTitle", "Edit Doctor");
                        model.addAttribute("formAction", "/admin/doctors/update/" + doctorId);
                        model.addAttribute("currentDoctorUsername", linkedUser.getUsername());
                        model.addAttribute("errorMessage", "Username already exists. Please choose another username.");
                        return "admin/doctors/form";
                    }

                    linkedUser.setUsername(doctorUsername);
                }

                if (doctorPassword != null && !doctorPassword.isBlank()) {
                    linkedUser.setPassword(passwordEncoder.encode(doctorPassword));
                }

                linkedUser = userRepository.save(linkedUser);
            }

            doctor.setUser(linkedUser);
        } else {
            doctor.setUser(linkedUser);
        }

        doctorService.updateDoctor(doctorId, doctor);
        return "redirect:/admin/doctors";
    }

    @GetMapping("/delete/{doctorId}")
    public String deleteDoctor(@PathVariable Long doctorId) {
        doctorService.deleteDoctor(doctorId);
        return "redirect:/admin/doctors";
    }
}