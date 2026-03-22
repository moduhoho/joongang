package com.ch.edukate.model.course;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ch.edukate.dto.Course;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class CourseServiceImpl implements CourseService{

	@Autowired
	private CourseDAO courseDAO;
	
	@Override
	@Transactional
	public void registCourse(Course course) {	
    	courseDAO.insertCourse(course);
        log.debug("강의 추가 처리");
	}

	@Override
	public void updateCourse(Course course) {
		courseDAO.updateCourse(course);
		 log.debug("강의 수정 처리");
	}

	@Override
	public void deleteCourse(Course course) {
		courseDAO.deleteCourse(course);
		log.debug("강의 삭제 처리");
	}

	@Override
	public List getCourseList() {
		return courseDAO.selectAll();
	}

	@Override
	public Course findByCourseId(int course_id) {
		return courseDAO.findByCourseId(course_id);
	}

	@Override
	public List<Course> findByTeacher(int memberId) {
		return courseDAO.selectByTeacher(memberId);
	}

	@Override
	public List<Course> findByCategory(int categoryId) {
		return courseDAO.selectByCategory(categoryId);
	}
	
	@Override
	public List search(String keyword) {
		return courseDAO.search(keyword);
	}

}
