package com.college.erp.service;

import com.college.erp.dto.dashboard.DashboardStats;
import com.college.erp.entity.Fee;
import com.college.erp.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;

@Service
public class DashboardService {

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private StaffRepository staffRepository;

    @Autowired
    private DepartmentRepository departmentRepository;

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private FeeRepository feeRepository;

    public DashboardStats getStats() {
        DashboardStats stats = new DashboardStats();

        stats.setTotalStudents(studentRepository.count());
        stats.setTotalStaff(staffRepository.count());
        stats.setTotalDepartments(departmentRepository.count());
        stats.setTotalCourses(courseRepository.count());

        stats.setActiveStudents(studentRepository.countByActive(true));
        stats.setActiveStaff(staffRepository.countByActive(true));

        BigDecimal pendingFees = feeRepository.getTotalPendingAmount();
        stats.setTotalPendingFees(pendingFees != null ? pendingFees : BigDecimal.ZERO);

        BigDecimal collectedFees = feeRepository.getTotalCollectedAmount();
        stats.setTotalCollectedFees(collectedFees != null ? collectedFees : BigDecimal.ZERO);

        stats.setPendingFeeCount(feeRepository.countByStatus(Fee.PaymentStatus.PENDING) +
                feeRepository.countByStatus(Fee.PaymentStatus.PARTIAL) +
                feeRepository.countByStatus(Fee.PaymentStatus.OVERDUE));

        stats.setPaidFeeCount(feeRepository.countByStatus(Fee.PaymentStatus.PAID));

        return stats;
    }
}
