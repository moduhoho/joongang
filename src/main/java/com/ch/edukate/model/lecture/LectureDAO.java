package com.ch.edukate.model.lecture;

import java.util.List;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Lecture;
import com.ch.edukate.dto.Member;

public interface LectureDAO {
	public void insertLecture(Lecture lecture);
	public List<Lecture> selectLectureByCourse(int courseId);	//하나의 강좌마다 여러 차시가 있으므로
	public int countByCourseId(int courseId);	//하나의 강좌마다 여러 차시가 있으므로
	public void deleteLecture(Lecture lecture);
	public void deleteByCourseId(int courseId);
	public Lecture findByLectureId(int lectureId);
	public void update(Lecture lecture);
	public void updateLectureOrderAfterDelete(Lecture lecture);
}
