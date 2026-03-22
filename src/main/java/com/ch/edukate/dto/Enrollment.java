package com.ch.edukate.dto;

import java.time.LocalDate;

import org.springframework.format.annotation.DateTimeFormat;

import lombok.Data;

@Data
public class Enrollment {
    private int enroll_id;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate enroll_day;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate expire_day;  // expire_day 필드 추가
    
    private Member member;
    private Course course;
}
