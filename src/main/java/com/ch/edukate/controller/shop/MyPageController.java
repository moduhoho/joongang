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
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Enrollment;
import com.ch.edukate.dto.Lecture;
import com.ch.edukate.dto.Member;
import com.ch.edukate.model.attendance.AttendanceService;
import com.ch.edukate.model.enrollment.EnrollService;
import com.ch.edukate.model.lecture.LectureService;

@Controller
public class MyPageController {
	@Autowired
	private EnrollService enrollService;
	
	@Autowired
	private LectureService lectureService;
	
	@Autowired
	private AttendanceService attendanceService;
	
	@GetMapping("/mypage")
	public String goMyPage(Model model, HttpSession session) {
		// 현재페이지를 마이페이지로 설정
		model.addAttribute("currentMenu", "mypage");
		model.addAttribute("currentSide", "main");
		 
		Member loginMember = (Member) session.getAttribute("member");
		List<Enrollment> enrollList = enrollService.findByMemberId(loginMember.getMember_id());
		
		model.addAttribute("enrollList", enrollList);
		model.addAttribute("enrollCount", enrollList.size());
		
		return "mypage/index";
	}
	
	@GetMapping("/mypage/successupdate")
	public String gosuccessupdate(Model model) {
		// 현재페이지를 마이페이지로 설정
		 model.addAttribute("currentMenu", "mypage");
		 model.addAttribute("currentSide", "updateform");
		 
		return "mypage/successupdate";
	}
	
	@GetMapping("/mypage/changepw")
	public String goChangePw(Model model) {
		// 현재페이지를 마이페이지로 설정
		 model.addAttribute("currentMenu", "mypage");
		 model.addAttribute("currentSide", "changepw");
		return "mypage/memchangepw";
	}
	
	@GetMapping("/mypage/delete")
	public String goMemDelete(Model model) {
		// 현재페이지를 마이페이지로 설정
		 model.addAttribute("currentMenu", "mypage");
		 model.addAttribute("currentSide", "delete");
		return "mypage/memdelete";
	}
	
	@PostMapping("/mypage/deleteEnroll")
	@ResponseBody
	public String deleteEnroll(@RequestParam("enroll_id") int enroll_id) {

		Enrollment enroll = enrollService.getEnrollmentById(enroll_id);

	    if(enroll == null) {
	        return "fail";
	    }

		int course_id = enroll.getCourse().getCourse_id();
		int member_id=enroll.getMember().getMember_id();
        
        attendanceService.deleteAttendanceByCourseAndMember(course_id, member_id);
        
	    enrollService.deleteEnrollment(enroll);

	    return "success";
	}
	
	@GetMapping("/mypage/portfolio")
	public String goPortfolio(Model model, HttpSession session) {
	    Member loginMember = (Member) session.getAttribute("member");
	    int member_id = loginMember.getMember_id();

	    List<Course> courseList = enrollService.findEnrollCoursesByMemberId(member_id);

	    Map<Integer, List<Lecture>> attendedLectureMap = new HashMap<>();
	    Map<Integer, Integer> totalLectureCountMap = new HashMap<>();  // course별 전체 강의 수
	    Map<Integer, Integer> attendanceRateMap = new HashMap<>();     // course별 출석률
	    Map<Integer, Integer> attendedCountMap = new HashMap<>();
	    
	    for (Course course : courseList) {
	        int course_id = course.getCourse_id();

	        List<Lecture> attendedLectures = attendanceService.findAttendedLecturesByCourseAndMember(course_id, member_id);
	        attendedLectureMap.put(course_id, attendedLectures);

	        int totalCount = lectureService.countByCourseId(course_id);  // 전체 강의 수
	        int attendedCount = attendedLectures != null ? attendedLectures.size() : 0;
	        int rate = totalCount > 0 ? (int)((double) attendedCount / totalCount * 100) : 0;

	        totalLectureCountMap.put(course_id, totalCount);
	        attendedCountMap.put(course_id, attendedCount);
	        attendanceRateMap.put(course_id, rate);
	    }

	    model.addAttribute("attendedCountMap", attendedCountMap);      
	    model.addAttribute("totalLectureCountMap", totalLectureCountMap); 
	    model.addAttribute("courseList", courseList);
	    model.addAttribute("attendedLectureMap", attendedLectureMap);
	    model.addAttribute("attendanceRateMap", attendanceRateMap);
	    model.addAttribute("currentMenu", "mypage");
	    model.addAttribute("currentSide", "portfolio");
	    return "mypage/portfolio";
	}
}
