package com.ch.edukate.model.course;

import java.util.List;

import com.ch.edukate.dto.Attendance;
import com.ch.edukate.dto.Course;

public interface CourseService {
	public void registCourse(Course course);
	public Course findByCourseId(int course_id);
	public List<Course> findByTeacher(int memberId);
	public List<Course> findByCategory(int categoryId);
	public void updateCourse(Course course);
	public void deleteCourse(Course course);
	public List getCourseList();//모든 목록 가져오기
	public List<Course> search(String keyword);
}
