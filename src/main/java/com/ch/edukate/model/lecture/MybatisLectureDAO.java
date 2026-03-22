package com.ch.edukate.model.lecture;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ch.edukate.dto.Lecture;
import com.ch.edukate.exception.LectureException;

import lombok.extern.slf4j.Slf4j;

@Repository
@Slf4j
public class MybatisLectureDAO implements LectureDAO{
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	
	@Override
	public void insertLecture(Lecture lecture) throws LectureException{
		try {
			sqlSessionTemplate.insert("Lecture.insertLecture", lecture);
		} catch (Exception e) {			
			e.printStackTrace();
			throw new LectureException("강의 차시 등록 실패", e);
		}
		
	}

	@Override
	public List<Lecture> selectLectureByCourse(int courseId) {
		return sqlSessionTemplate.selectList("Lecture.selectLectureByCourse", courseId);
	}

	@Override
	public int countByCourseId(int courseId) {
		return sqlSessionTemplate.selectOne("Lecture.countByCourseId", courseId);
	}

	@Override
	public void deleteLecture(Lecture lecture) throws LectureException{
		try {
	        sqlSessionTemplate.delete("Lecture.deleteLecture", lecture);
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new LectureException("강의 차시 삭제 실패", e);
	    }
		
	}

	@Override
	public Lecture findByLectureId(int lectureId) {
		return sqlSessionTemplate.selectOne("Lecture.findByLectureId", lectureId);
	}

	@Override
	public void update(Lecture lecture) throws LectureException{
		try {
			sqlSessionTemplate.update("Lecture.update", lecture);
		} catch (Exception e) {
			e.printStackTrace();
			throw new LectureException("강의 차시 수정 실패", e);
		}
		
	}

	@Override
	public void deleteByCourseId(int courseId){
	        sqlSessionTemplate.delete("Lecture.deleteByCourseId", courseId);
		
	}

	@Override
	public void updateLectureOrderAfterDelete(Lecture lecture) throws LectureException{
		try {
	        sqlSessionTemplate.update("Lecture.updateLectureOrderAfterDelete", lecture);
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new LectureException("차시 정렬 실패", e);
	    }
		
	}

}
