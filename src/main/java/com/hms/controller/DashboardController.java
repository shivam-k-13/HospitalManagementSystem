package com.hms.controller;

import com.hms.service.AppointmentService;
import com.hms.service.BillService;
import com.hms.service.DoctorService;
import com.hms.service.PatientService;
import com.hms.service.TreatmentService;
import com.hms.service.WardService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    private final DoctorService doctorService;
    private final PatientService patientService;
    private final AppointmentService appointmentService;
    private final WardService wardService;
    private final TreatmentService treatmentService;
    private final BillService billService;

    public DashboardController(DoctorService doctorService,
                               PatientService patientService,
                               AppointmentService appointmentService,
                               WardService wardService,
                               TreatmentService treatmentService,
                               BillService billService) {
        this.doctorService = doctorService;
        this.patientService = patientService;
        this.appointmentService = appointmentService;
        this.wardService = wardService;
        this.treatmentService = treatmentService;
        this.billService = billService;
    }

    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {

        long doctorCount = doctorService.countDoctors();
        long patientCount = patientService.countPatients();
        long appointmentCount = appointmentService.countAppointments();
        long wardCount = wardService.countWards();
        long treatmentCount = treatmentService.countTreatments();
        long billCount = billService.countBills();

        long pendingBillCount = billService.getAllBills()
                .stream()
                .filter(bill -> bill.getPaymentStatus() != null)
                .filter(bill -> "UNPAID".equalsIgnoreCase(bill.getPaymentStatus())
                        || "PARTIAL".equalsIgnoreCase(bill.getPaymentStatus()))
                .count();

        model.addAttribute("doctorCount", doctorCount);
        model.addAttribute("patientCount", patientCount);
        model.addAttribute("appointmentCount", appointmentCount);
        model.addAttribute("wardCount", wardCount);
        model.addAttribute("treatmentCount", treatmentCount);
        model.addAttribute("billCount", billCount);
        model.addAttribute("pendingBillCount", pendingBillCount);

        return "admin/dashboard";
    }

    @GetMapping("/doctor/dashboard")
    public String doctorDashboard() {
        return "doctor/dashboard";
    }

    @GetMapping("/patient/dashboard")
    public String patientDashboard() {
        return "patient/dashboard";
    }

    @GetMapping("/receptionist/dashboard")
    public String receptionistDashboard() {
        return "receptionist/dashboard";
    }
}