package com.ch.edukate.model.enrollment;

import java.util.List;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;

public interface EnrollService {
	public void addEnrollment(Enrollment enrollment);
	public List<Enrollment> findByMemberId(int memberId);
	public void deleteEnrollment(Enrollment enrollment);
	public boolean isAlreadyEnrolled(int memberId, int courseId);
	public List<Course> findEnrollCoursesByMemberId(int member_id);
	public List<Course> findTopEnrolledCourses();
	public Enrollment getEnrollmentById(int enroll_id);
	public void deleteEnrollByCourseId(int course_id);
	public void deleteEnrollByMemberId(int member_id);
}
