package com.ch.edukate.model.course;


import java.util.List;
import com.ch.edukate.dto.Course;

public interface CourseDAO {
	public void insertCourse(Course course);
	public List<Course> selectByTeacher(int memberId);
	public List<Course> selectByCategory(int categoryId);
	public List selectAll();//모든 레코드 가져오기
	public void updateCourse(Course course);	
	public Course findByCourseId(int course_id);
	public void deleteCourse(Course course);
	public List<Course> search(String keyword);
}
