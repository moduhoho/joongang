package com.ch.edukate.model.course;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ch.edukate.dto.Course;
import com.ch.edukate.exception.CourseException;

import lombok.extern.slf4j.Slf4j;

@Repository
@Slf4j
public class MybatisCourseDAO implements CourseDAO{
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	@Override
	public void insertCourse(Course course) throws CourseException {
		try {
			sqlSessionTemplate.insert("Course.insertCourse", course);
		} catch (Exception e) {
			
			e.printStackTrace();
			throw new CourseException("강의 등록 실패", e);
		}
		
	}
	
	@Override
	public List selectAll() {
		return sqlSessionTemplate.selectList("Course.selectAllCourse");
	}

	@Override
	public void updateCourse(Course course) throws CourseException{
		try {
			sqlSessionTemplate.update("Course.updateCourse", course);
		} catch (Exception e) {
			e.printStackTrace();
			throw new CourseException("강의 수정 실패", e);
		}
		
	}

	@Override
	public Course findByCourseId(int course_id) {
		return sqlSessionTemplate.selectOne("Course.findByCourseId", course_id);	
	}

	@Override
	public void deleteCourse(Course course) throws CourseException {
		try {
	        sqlSessionTemplate.delete("Course.deleteCourse", course);
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new CourseException("강의 삭제 실패", e);
	    }
		
	}

	@Override
	public List<Course> selectByTeacher(int memberId) {
		return sqlSessionTemplate.selectList("Course.selectByTeacher", memberId);
	}

	@Override
	public List<Course> selectByCategory(int categoryId) {
		return sqlSessionTemplate.selectList("Course.selectByCategory", categoryId);
	}

	@Override
	public List<Course> search(String keyword) {
	    // String을 바로 보내지 말고, Map에 담아서 보냅니다.
	    Map<String, Object> paramMap = new HashMap<>();
	    paramMap.put("keyword", keyword);
	    
	    return sqlSessionTemplate.selectList("Course.search", paramMap);
	}
}
