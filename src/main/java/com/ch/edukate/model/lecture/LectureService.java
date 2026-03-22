package com.ch.edukate.model.lecture;

import java.util.List;

import com.ch.edukate.dto.Lecture;

public interface LectureService {
	public void registLecture(Lecture lecture);
	public List<Lecture> findByCourseId(int courseId);
	public int countByCourseId(int courseId);
	public void deleteLecture(Lecture lecture);
	public void deleteByCourseId(int courseId);
	public Lecture findByLectureId(int lecture_id);
	public void update(Lecture lecture);
}
