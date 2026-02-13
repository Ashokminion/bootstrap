package com.college.erp.repository;

import com.college.erp.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CourseRepository extends JpaRepository<Course, Long> {
    Optional<Course> findByCode(String code);

    Boolean existsByCode(String code);

    List<Course> findByDepartmentId(Long departmentId);

    List<Course> findBySemester(Integer semester);

    List<Course> findByActiveTrue();
}
