package com.ch.edukate.model.enrollment;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class EnrollServiceimpl implements EnrollService{

	@Autowired
	private EnrollDAO enrollDAO;
	
	
	@Override
	@Transactional
	public void addEnrollment(Enrollment enrollment) {
		enrollDAO.insertEnrollment(enrollment);
        log.debug("수강 신청 처리");
	}

	@Override
	public List<Enrollment> findByMemberId(int memberId) {
		return enrollDAO.selectMyEnrollment(memberId);
	}

	@Override
	public void deleteEnrollment(Enrollment enrollment) {
		enrollDAO.deleteEnrollment(enrollment);
		log.debug("수강 신청 삭제 처리");
		
	}

	@Override
	public boolean isAlreadyEnrolled(int memberId, int courseId) {
		return enrollDAO.checkEnrollmentExist(memberId, courseId) > 0;  // 이미 존재하면 1 이상 반환
	}

	@Override
	public List<Course> findEnrollCoursesByMemberId(int member_id) {
		return enrollDAO.findEnrollCoursesByMemberId(member_id);
	}
	
	@Override
	public List<Course> findTopEnrolledCourses() {
	    return enrollDAO.findTopEnrolledCourses();
	}

	@Override
	public Enrollment getEnrollmentById(int enroll_id) {
		return enrollDAO.findEnrollmentById(enroll_id);
	}

	@Override
	public void deleteEnrollByCourseId(int course_id) {
		enrollDAO.deleteEnrollByCourseId(course_id);
		
	}

	@Override
	public void deleteEnrollByMemberId(int member_id) {
		enrollDAO.deleteEnrollByMemberId(member_id);
		
	}

}
