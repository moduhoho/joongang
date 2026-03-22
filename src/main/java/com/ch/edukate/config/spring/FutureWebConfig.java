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
import org.springframework.web.servlet.config.annotation.WebMvcConfigurerAdapter;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration 
@EnableWebMvc 
@ComponentScan(basePackages = {"com.ch.edukate.controller.shop"})
public class FutureWebConfig extends WebMvcConfigurerAdapter{
	 
	@Bean
    public InternalResourceViewResolver viewResolver() {
        InternalResourceViewResolver rv = new InternalResourceViewResolver();
        rv.setPrefix("/WEB-INF/views/");
        rv.setSuffix(".jsp");
        return rv;
    }
	
	@Bean
	public JndiTemplate jndiTemplate() {
		return new JndiTemplate();
	}
	
	@Bean
	public RestTemplate restTemplate() {
		return new RestTemplate();
	}
}