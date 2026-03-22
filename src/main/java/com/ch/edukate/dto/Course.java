package com.ch.edukate.dto;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.Data;

@Data
public class Course {
	private int course_id;
	private String title;
	private String description;
	private String thumbnail_path;
	private int member_id;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate start_day;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	private LocalDate last_day;
	
	private Member member; // member에 role이 teacher인 것만 나오게 할거임.
	private Category category;
	
}
