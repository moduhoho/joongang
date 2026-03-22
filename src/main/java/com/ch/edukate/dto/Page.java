package com.ch.edukate.dto;

import lombok.Data;

@Data
public class Page {
	private int page_id;
	private int page_order;
	private String page_content;
	private String video_url;
	private String jpg_path;

	private Lecture lecture;
}
