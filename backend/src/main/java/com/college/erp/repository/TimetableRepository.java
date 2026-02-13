package com.college.erp.repository;

import com.college.erp.entity.Timetable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.DayOfWeek;
import java.util.List;

@Repository
public interface TimetableRepository extends JpaRepository<Timetable, Long> {
    List<Timetable> findByCourseIdAndYearAndSection(Long courseId, Integer year, String section);

    List<Timetable> findByStaffId(Long staffId);

    List<Timetable> findByYearAndSection(Integer year, String section);

    List<Timetable> findByDayOfWeek(DayOfWeek dayOfWeek);

    @Query("SELECT t FROM Timetable t WHERE t.course.id = :courseId AND t.year = :year AND t.section = :section AND t.dayOfWeek = :dayOfWeek AND t.active = true ORDER BY t.startTime")
    List<Timetable> findScheduleForClassAndDay(@Param("courseId") Long courseId, @Param("year") Integer year,
            @Param("section") String section, @Param("dayOfWeek") DayOfWeek dayOfWeek);

    @Query("SELECT t FROM Timetable t WHERE t.staff.id = :staffId AND t.dayOfWeek = :dayOfWeek AND t.active = true ORDER BY t.startTime")
    List<Timetable> findStaffScheduleForDay(@Param("staffId") Long staffId, @Param("dayOfWeek") DayOfWeek dayOfWeek);
}
