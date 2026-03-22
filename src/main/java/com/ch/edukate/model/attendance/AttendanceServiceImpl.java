package com.ch.edukate.model.attendance;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ch.edukate.dto.Attendance;
import com.ch.edukate.dto.Enrollment;
import com.ch.edukate.dto.Lecture;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class AttendanceServiceImpl implements AttendanceService{

	@Autowired
    private AttendanceDAO attendanceDAO;
	
	@Override
    @Transactional
	public void registAttendance(Attendance attendance) {
		attendanceDAO.insertAttendance(attendance);
        log.debug("출석 기록 추가 처리: {}", attendance);
		
	}

	@Override
	public boolean countWatchedByMemberAndLecture(int memberId, int lectureId) {
		return attendanceDAO.countWatchedByMemberAndLecture(memberId, lectureId) > 0;  // 이미 존재하면 1 이상 반환
	}

	@Override
	public List<Attendance> getAttendanceByMember(int memberId) {
		List<Attendance> list = attendanceDAO.selectByMember(memberId);
        log.debug("회원ID {} 출석 기록 조회: {}건", memberId, list.size());
        return list;
	}

	@Override
	public void updateAttendance(Attendance attendance) {
		attendanceDAO.updateAttendance(attendance);
		 log.debug("시청 기록 업데이트 처리");
	}

	@Override
	public List<Lecture> findAttendedLecturesByCourseAndMember(int course_id, int member_id) {
	    return attendanceDAO.findAttendedLecturesByCourseAndMember(course_id, member_id);
	}

	@Override
	public void deleteAttendanceByCourseAndMember(int course_id, int member_id) {
		attendanceDAO.deleteAttendanceByCourseAndMember(course_id, member_id);
	}

	@Override
	public void deleteAttendanceByCourseId(int course_id) {
		attendanceDAO.deleteAttendanceByCourseId(course_id);
	}

	@Override
	public void deleteAttendanceByMemberId(int member_id) {
		attendanceDAO.deleteAttendanceByMemberId(member_id);
		
	}

}
