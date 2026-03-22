package com.ch.edukate.exception;

public class EnrollException extends RuntimeException{
	
	public EnrollException(String msg) {
		super(msg);  
	}
	
	public EnrollException(String msg, Throwable e) {
		super(msg, e); 
	}
	
	public EnrollException(Throwable e) {
		super(e); 
	}
}

