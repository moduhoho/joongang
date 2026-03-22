package com.ch.edukate.model.enrollment;

import java.util.HashMap;
import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;
import com.ch.edukate.exception.EnrollException;

import lombok.extern.slf4j.Slf4j;

@Repository
@Slf4j
public class MybatisEnrollDAO implements EnrollDAO{
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;	
	
	@Override
	public void insertEnrollment(Enrollment enrollment) throws EnrollException {
		try {
			sqlSessionTemplate.insert("Enrollment.insertEnrollment", enrollment);
		} catch (Exception e) {			
			e.printStackTrace();
			throw new EnrollException("수강 신청 실패", e);
		}
	}

	@Override
	public List selectMyEnrollment(int memberId) {
		return sqlSessionTemplate.selectList("Enrollment.selectMyEnrollment", memberId);	
	}

	@Override
	public void deleteEnrollment(Enrollment enrollment) throws EnrollException{
		try {
	        sqlSessionTemplate.delete("Enrollment.deleteEnrollment", enrollment);
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new EnrollException("수강 철회 실패", e);
	    }
		
	}

	@Override
	public int checkEnrollmentExist(int memberId, int courseId) {
		Integer count = sqlSessionTemplate.selectOne("Enrollment.checkEnrollmentExist", 
                new HashMap<String, Object>() {{
                    put("member_id", memberId);
                    put("course_id", courseId);
                }});

			// count가 null인 경우 0을 반환하도록 처리
			return (count != null) ? count : 0;
}

	@Override
	public List<Course> findEnrollCoursesByMemberId(int member_id) {
		return sqlSessionTemplate.selectList("Enrollment.findEnrollCoursesByMemberId", member_id);
	}
	
	@Override
	public List<Course> findTopEnrolledCourses() {
	    return sqlSessionTemplate.selectList("Enrollment.findTopEnrolledCourses");
	}

	@Override
	public Enrollment findEnrollmentById(int enroll_id) {
		return sqlSessionTemplate.selectOne("Enrollment.getEnrollmentById", enroll_id);
	}

	@Override
	public void deleteEnrollByCourseId(int course_id) {
		sqlSessionTemplate.delete("Enrollment.deleteEnrollByCourseId", course_id);
		
	}

	@Override
	public void deleteEnrollByMemberId(int member_id) {
		sqlSessionTemplate.delete("Enrollment.deleteEnrollByMemberId", member_id);
		
	}
	
}


