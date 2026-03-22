package com.ch.edukate.model.lecture;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ch.edukate.dto.Lecture;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class LectureServiceImpl implements LectureService{
	@Autowired
	private LectureDAO lectureDAO;
	
	
	@Override
	@Transactional
	public void registLecture(Lecture lecture) {
		lectureDAO.insertLecture(lecture);
        log.debug("강의 차시 추가 처리");
		
	}

	@Override
	public List<Lecture> findByCourseId(int courseId) {
		return lectureDAO.selectLectureByCourse(courseId);
	}

	@Override
	public int countByCourseId(int courseId) {
		return lectureDAO.countByCourseId(courseId);
	}

	@Override
	@Transactional
	public void deleteLecture(Lecture lecture) {
		lectureDAO.deleteLecture(lecture);
	    log.debug("강의 차시 삭제 처리");

	    lectureDAO.updateLectureOrderAfterDelete(lecture);
	    log.debug("삭제 후 차시 정렬 완료");
		
	}

	@Override
	public Lecture findByLectureId(int lecture_id) {
		return lectureDAO.findByLectureId(lecture_id);
	}

	@Override
	public void update(Lecture lecture) {
		lectureDAO.update(lecture);
		log.debug("강의 차시 수정 완료");
		
	}

	@Override
	public void deleteByCourseId(int courseId) {
		lectureDAO.deleteByCourseId(courseId);
		log.debug("강의 차시 삭제 처리");
	}
}
