package com.ch.edukate.config.spring;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.jndi.JndiTemplate;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurerAdapter;

import com.ch.edukate.controller.shop.LoginCheckInterceptor;

@Configuration
@EnableWebMvc
@ComponentScan(basePackages = {"com.ch.edukate.controller"})
public class MainWebConfig extends WebMvcConfigurerAdapter {

	@Bean
	public RestTemplate restTemplate() {
		return new RestTemplate();
	}
	
	@Override
	public void addInterceptors(InterceptorRegistry registry) {
		// 특수 공백 제거 완료
		registry.addInterceptor(new LoginCheckInterceptor())
        .addPathPatterns("/**")
        .excludePathPatterns(
            "/", "/about", "/courses", "/courses/coursedetail/**",
            "/member/**",
            "/admin/**",
            "/enroll/**",
            "/oauth2/**",
            "/login/callback/**",
            "/static/**"
                      
        );
	}

}