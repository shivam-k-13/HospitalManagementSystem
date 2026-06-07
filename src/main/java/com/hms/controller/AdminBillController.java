package com.hms.controller;

import com.hms.entity.Bill;
import com.hms.service.AppointmentService;
import com.hms.service.BillService;
import com.hms.service.PatientService;
import com.hms.service.TreatmentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/bills")
public class AdminBillController {

    private final BillService billService;
    private final PatientService patientService;
    private final AppointmentService appointmentService;
    private final TreatmentService treatmentService;

    public AdminBillController(BillService billService,
                               PatientService patientService,
                               AppointmentService appointmentService,
                               TreatmentService treatmentService) {
        this.billService = billService;
        this.patientService = patientService;
        this.appointmentService = appointmentService;
        this.treatmentService = treatmentService;
    }

    @GetMapping
    public String listBills(Model model) {
        model.addAttribute("bills", billService.getAllBills());
        return "admin/bills/list";
    }

    @GetMapping("/new")
    public String showAddBillForm(Model model) {
        model.addAttribute("bill", new Bill());
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        model.addAttribute("treatments", treatmentService.getAllTreatments());
        model.addAttribute("pageTitle", "Generate Bill");
        model.addAttribute("formAction", "/admin/bills/save");
        model.addAttribute("selectedPatientId", 0L);
        model.addAttribute("selectedAppointmentId", 0L);
        model.addAttribute("selectedTreatmentId", 0L);
        return "admin/bills/form";
    }

    @PostMapping("/save")
    public String saveBill(@ModelAttribute Bill bill,
                           @RequestParam Long patientId,
                           @RequestParam(required = false) Long appointmentId,
                           @RequestParam(required = false) Long treatmentId) {

        billService.saveBill(bill, patientId, appointmentId, treatmentId);
        return "redirect:/admin/bills";
    }

    @GetMapping("/edit/{billId}")
    public String showEditBillForm(@PathVariable Long billId, Model model) {

        Bill bill = billService.getBillById(billId)
                .orElseThrow(() -> new RuntimeException("Bill not found with ID: " + billId));

        model.addAttribute("bill", bill);
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        model.addAttribute("treatments", treatmentService.getAllTreatments());
        model.addAttribute("pageTitle", "Edit Bill");
        model.addAttribute("formAction", "/admin/bills/update/" + billId);
        model.addAttribute("selectedPatientId", bill.getPatient().getPatientId());
        model.addAttribute("selectedAppointmentId",
                bill.getAppointment() == null ? 0L : bill.getAppointment().getAppointmentId());
        model.addAttribute("selectedTreatmentId",
                bill.getTreatment() == null ? 0L : bill.getTreatment().getTreatmentId());

        return "admin/bills/form";
    }

    @PostMapping("/update/{billId}")
    public String updateBill(@PathVariable Long billId,
                             @ModelAttribute Bill bill,
                             @RequestParam Long patientId,
                             @RequestParam(required = false) Long appointmentId,
                             @RequestParam(required = false) Long treatmentId) {

        billService.updateBill(billId, bill, patientId, appointmentId, treatmentId);
        return "redirect:/admin/bills";
    }

    @GetMapping("/delete/{billId}")
    public String deleteBill(@PathVariable Long billId) {
        billService.deleteBill(billId);
        return "redirect:/admin/bills";
    }
}