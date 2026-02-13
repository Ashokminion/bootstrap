package com.college.erp.repository;

import com.college.erp.entity.Fee;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;

@Repository
public interface FeeRepository extends JpaRepository<Fee, Long> {
    List<Fee> findByStudentId(Long studentId);

    List<Fee> findByStatus(Fee.PaymentStatus status);

    List<Fee> findByStudentIdAndStatus(Long studentId, Fee.PaymentStatus status);

    @Query("SELECT f FROM Fee f WHERE f.status IN ('PENDING', 'PARTIAL', 'OVERDUE')")
    List<Fee> findPendingFees();

    @Query("SELECT SUM(f.balanceAmount) FROM Fee f WHERE f.status IN ('PENDING', 'PARTIAL', 'OVERDUE')")
    BigDecimal getTotalPendingAmount();

    @Query("SELECT SUM(f.paidAmount) FROM Fee f WHERE f.status = 'PAID'")
    BigDecimal getTotalCollectedAmount();

    @Query("SELECT COUNT(f) FROM Fee f WHERE f.status = :status")
    Long countByStatus(@Param("status") Fee.PaymentStatus status);
}
