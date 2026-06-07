package com.hms.repository;

import com.hms.entity.Bill;
import com.hms.entity.Patient;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface BillRepository extends JpaRepository<Bill, Long> {

    List<Bill> findByPatient(Patient patient);

    List<Bill> findByPaymentStatusIgnoreCase(String paymentStatus);
}