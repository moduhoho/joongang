package com.ch.edukate.exception;

public class PageException extends RuntimeException{
	
	public PageException(String msg) {
		super(msg);  
	}
	
	public PageException(String msg, Throwable e) {
		super(msg, e); 
	}
	
	public PageException(Throwable e) {
		super(e); 
	}
}

