package com.ch.edukate.controller.shop;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.ch.edukate.dto.Course;
import com.ch.edukate.model.course.CourseService;
import com.ch.edukate.model.enrollment.EnrollService;

@Controller
public class MainController {
	@Autowired
	CourseService courseService;
	
	@Autowired
	EnrollService enrollService;
	
	@GetMapping("/")
	public String home(Model model) {
	    model.addAttribute("currentMenu", "home");
	    List<Course> courseList = courseService.getCourseList();
	    model.addAttribute("allCoursesList", courseList);

	    List<Course> topCourses = enrollService.findTopEnrolledCourses();
	    
	    model.addAttribute("topCoursesList", topCourses);

	    return "main/index";
	}
	
}










