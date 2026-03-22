package com.ch.edukate.exception;

public class LectureException extends RuntimeException{
	
	public LectureException(String msg) {
		super(msg);  
	}
	
	public LectureException(String msg, Throwable e) {
		super(msg, e); 
	}
	
	public LectureException(Throwable e) {
		super(e); 
	}
}

