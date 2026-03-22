package com.ch.edukate.controller.shop;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;
import com.ch.edukate.dto.Member;
import com.ch.edukate.model.course.CourseService;
import com.ch.edukate.model.enrollment.EnrollService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class CoursesController {
	@Autowired
	private CourseService courseService;
	
	@Autowired
	private EnrollService enrollService;
		
	@GetMapping("/courses")
	public String courseList(@RequestParam(required = false) String keyword, Model model) {

	    List<Course> courseList;

	    if (keyword == null || keyword.trim().isEmpty()) {
	        courseList = courseService.getCourseList();
	    } else {
	        courseList = courseService.search(keyword);
	    }
	    model.addAttribute("currentMenu", "courses");
	    model.addAttribute("courseList", courseList);

	    return "courses/main";
	}
	
	@GetMapping("/courses/coursedetail")
	public String goCoursePage(@RequestParam int course_id, Model model) {	
		model.addAttribute("currentMenu", "courses");		 

		Course courseByCourseId =courseService.findByCourseId(course_id); 		
		model.addAttribute("courseByCourseId", courseByCourseId); 		
		
		return "courses/coursedetail";
	}
	
	@PostMapping("/enroll/course")
	@ResponseBody
	public Map<String, Object> registCourse(@RequestParam("course_id") int courseId, HttpSession session) {
	    Map<String, Object> result = new HashMap<>();
	    
	    // 로그인 체크
	    Member loginMember = (Member) session.getAttribute("member");
	    if (loginMember == null) {
	        result.put("success", false);
	        result.put("message", "로그인 상태가 아닙니다.");
	        return result;
	    }

	    Course course = courseService.findByCourseId(courseId);
	    
	    
	    // 수강 신청
	    Enrollment enroll = new Enrollment();
	    enroll.setMember(loginMember);

	    enroll.setCourse(course);
	    enroll.setExpire_day(course.getLast_day());

	    try {
	        // 이미 수강 신청이 되어 있는지 확인
	        boolean isAlreadyEnrolled = enrollService.isAlreadyEnrolled(loginMember.getMember_id(), courseId);
	        
	        if (isAlreadyEnrolled) {
	            result.put("success", false);
	            result.put("message", "이미 해당 강의를 수강신청 하셨습니다.");
	            return result;
	        }
	        
	        enrollService.addEnrollment(enroll);
	        result.put("success", true);
	        result.put("message", "수강 신청 성공");
	    } catch (Exception e) {
	        e.printStackTrace();
	        result.put("success", false);
	        result.put("message", "수강 신청 실패");
	    }
	    return result;
	}
	
}