package com.ch.edukate.util;

import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class ShaManager {
	public static String getHash(String string) {
		// String password = "minzino";
		
		StringBuffer hexString = new StringBuffer();
		
		try {
			MessageDigest digest = MessageDigest.getInstance("SHA-256");			
			byte[] hash = digest.digest(string.getBytes("utf-8"));

			for(int i = 0;i < hash.length ; i++) {
				String hex = Integer.toHexString(0xff &hash[i]);
				
				if(hex.length() == 1) {
					hexString.append("0");
				}
				System.out.println(hex);
				hexString.append(hex);
			}
		} catch (NoSuchAlgorithmException e) {			
			e.printStackTrace();
		}  catch (UnsupportedEncodingException e) {			
			e.printStackTrace();
		}		
		return hexString.toString();		
	}
	
	public static void main(String[] args) {
		String result = getHash("dog");
		System.out.println(result);
	}
}
