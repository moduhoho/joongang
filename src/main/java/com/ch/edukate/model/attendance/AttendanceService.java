package com.ch.edukate.model.attendance;

import java.util.List;

import com.ch.edukate.dto.Attendance;
import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;
import com.ch.edukate.dto.Lecture;

public interface AttendanceService {
    public void registAttendance(Attendance attendance);
    public boolean countWatchedByMemberAndLecture(int memberId, int lectureId);
    public List<Attendance> getAttendanceByMember(int memberId);
    public void updateAttendance(Attendance attendance);
    public List<Lecture> findAttendedLecturesByCourseAndMember(int course_id, int member_id);
    public void deleteAttendanceByCourseAndMember(int course_id, int member_id);
    public void deleteAttendanceByCourseId(int course_id);
    public void deleteAttendanceByMemberId(int member_id);
}
