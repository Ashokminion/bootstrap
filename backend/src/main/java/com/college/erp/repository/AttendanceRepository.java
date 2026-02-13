package com.college.erp.repository;

import com.college.erp.entity.Attendance;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Repository
public interface AttendanceRepository extends JpaRepository<Attendance, Long> {
    Optional<Attendance> findByStudentIdAndDate(Long studentId, LocalDate date);

    List<Attendance> findByStudentId(Long studentId);

    List<Attendance> findByDate(LocalDate date);

    List<Attendance> findByStudentIdAndDateBetween(Long studentId, LocalDate startDate, LocalDate endDate);

    @Query("SELECT a FROM Attendance a WHERE a.student.id IN :studentIds AND a.date = :date")
    List<Attendance> findByStudentIdsAndDate(@Param("studentIds") List<Long> studentIds, @Param("date") LocalDate date);

    @Query("SELECT a FROM Attendance a WHERE a.student.year = :year AND a.student.section = :section AND a.date = :date")
    List<Attendance> findByYearSectionAndDate(@Param("year") Integer year, @Param("section") String section,
            @Param("date") LocalDate date);

    @Query("SELECT COUNT(a) FROM Attendance a WHERE a.student.id = :studentId AND a.status = 'PRESENT' AND a.date BETWEEN :startDate AND :endDate")
    Long countPresentDays(@Param("studentId") Long studentId, @Param("startDate") LocalDate startDate,
            @Param("endDate") LocalDate endDate);
}
