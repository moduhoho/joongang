package com.ch.edukate.model.attendance;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import com.ch.edukate.dto.Member;
import com.ch.edukate.exception.CourseException;
import com.ch.edukate.dto.Attendance;
import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Lecture;

import lombok.extern.slf4j.Slf4j;

@Repository
@Slf4j
public class MybatisAttendanceDAO implements AttendanceDAO{

	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	
	@Override
	public void insertAttendance(Attendance attendance) {
		sqlSessionTemplate.insert("Attendance.insertAttendance", attendance);
		log.debug("출석 기록 추가: {}", attendance);
	}

	public int countWatchedByMemberAndLecture(int memberId, int lectureId) {
	    Member member = new Member();
	    member.setMember_id(memberId); // 매개변수로 받은 ID 세팅

	    Lecture lecture = new Lecture();
	    lecture.setLecture_id(lectureId); // 매개변수로 받은 ID 세팅

	    Attendance param = new Attendance();
	    param.setMember(member);
	    param.setLecture(lecture);

	    return sqlSessionTemplate.selectOne("Attendance.countWatchedByMemberAndCourse", param);
	}

	@Override
	public List<Attendance> selectByMember(int memberId) {
		return sqlSessionTemplate.selectList("Attendance.selectByMember", memberId);
	}

	@Override
	public void updateAttendance(Attendance attendance) throws CourseException{
		try {
			sqlSessionTemplate.update("Attendance.updateAttendance", attendance);
		} catch (Exception e) {
			e.printStackTrace();
			throw new CourseException("강의 수정 실패", e);
		}
		
	}

	@Override
	// MybatisAttendanceDAO
	public List<Lecture> findAttendedLecturesByCourseAndMember(int course_id, int member_id) {
	    Map<String, Object> param = new HashMap<>();
	    param.put("course_id", course_id);
	    param.put("member_id", member_id);
	    return sqlSessionTemplate.selectList("Attendance.findAttendedLecturesByCourseAndMember", param);
	}

	@Override
	public void deleteAttendanceByCourseAndMember(int course_id, int member_id) {

	    Map<String, Object> param = new HashMap<>();
	    param.put("course_id", course_id);
	    param.put("member_id", member_id);

	    sqlSessionTemplate.delete("Attendance.deleteAttendance", param);
	}

	@Override
	public void deleteAttendanceByCourseId(int course_id) {
		sqlSessionTemplate.delete("Attendance.deleteAttendanceByCourseId", course_id);
		
	}

	@Override
	public void deleteAttendanceByMemberId(int member_id) {
		sqlSessionTemplate.delete("Attendance.deleteAttendanceByMemberId", member_id);
	}

}
