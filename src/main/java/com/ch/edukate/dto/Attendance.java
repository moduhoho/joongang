package com.ch.edukate.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.Data;

@Data
public class Attendance {
	private int attendance_id;
	private Member member;
	private Lecture lecture;
	
	 @DateTimeFormat(pattern = "yyyy-MM-dd")
	 private LocalDateTime watched_at;  // TIMESTAMP
}
