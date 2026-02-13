package com.college.erp.dto.student;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class StudentResponse {
    private Long id;
    private String rollNumber;
    private String firstName;
    private String lastName;
    private String email;
    private String phone;
    private LocalDate dateOfBirth;
    private String gender;
    private String address;
    private Long departmentId;
    private String departmentName;
    private Long courseId;
    private String courseName;
    private Integer year;
    private String section;
    private LocalDate admissionDate;
    private Boolean active;
}
