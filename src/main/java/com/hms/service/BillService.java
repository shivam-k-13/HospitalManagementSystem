package com.hms.service;

import com.hms.entity.Bill;

import java.util.List;
import java.util.Optional;

public interface BillService {

    List<Bill> getAllBills();

    List<Bill> getBillsByPatientUsername(String username);

    Bill saveBill(Bill bill, Long patientId, Long appointmentId, Long treatmentId);

    Optional<Bill> getBillById(Long billId);

    Bill updateBill(Long billId, Bill bill, Long patientId, Long appointmentId, Long treatmentId);

    void deleteBill(Long billId);

    long countBills();
}