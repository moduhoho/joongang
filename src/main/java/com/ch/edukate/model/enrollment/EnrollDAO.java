package com.ch.edukate.model.enrollment;

import java.util.List;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;

public interface EnrollDAO {
	public void insertEnrollment(Enrollment enrollment);
	public  List<Enrollment> selectMyEnrollment(int memberId);
	public void deleteEnrollment(Enrollment enrollment);
	public int checkEnrollmentExist(int memberId, int courseId);
	public List<Course> findEnrollCoursesByMemberId(int member_id);
	public List<Course> findTopEnrolledCourses();
	public Enrollment findEnrollmentById(int enroll_id);
	public void deleteEnrollByCourseId(int course_id);
	public void deleteEnrollByMemberId(int member_id);
}
