package com.college.erp.dto.dashboard;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class DashboardStats {
    private Long totalStudents;
    private Long totalStaff;
    private Long totalDepartments;
    private Long totalCourses;
    private Long activeStudents;
    private Long activeStaff;
    private BigDecimal totalPendingFees;
    private BigDecimal totalCollectedFees;
    private Long pendingFeeCount;
    private Long paidFeeCount;
}
