package com.ch.edukate.exception;

public class CourseException extends RuntimeException{
	
	public CourseException(String msg) {
		super(msg);  
	}
	
	public CourseException(String msg, Throwable e) {
		super(msg, e); 
	}
	
	public CourseException(Throwable e) {
		super(e); 
	}
}

