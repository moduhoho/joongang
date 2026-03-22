package com.ch.edukate.dto;

import lombok.Data;

@Data
public class Lecture {
	private int lecture_id; // 전체 COURSE기준으로 올라갈 ID
	private String title;
	private int lecture_order; //하나의 COURSE마다 추가되면 올라갈 차시
	private String portfolio_summary;
	private String video_url;
	
	private Course course;
}
