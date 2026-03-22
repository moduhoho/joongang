package com.ch.edukate.dto;

import java.time.LocalDate;
import java.time.LocalDateTime;

import org.springframework.format.annotation.DateTimeFormat;
import lombok.Data;

@Data
public class Member {
    private int member_id;
    private String id;
    private String pw;
    private String name;
    private String email;
    private String role;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDateTime join_date;   // TIMESTAMP
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDateTime update_date;   // TIMESTAMP
}

