package com.ch.edukate.controller.shop;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.ch.edukate.dto.Attendance;
import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Lecture;
import com.ch.edukate.dto.Member;
import com.ch.edukate.model.attendance.AttendanceService;
import com.ch.edukate.model.course.CourseService;
import com.ch.edukate.model.enrollment.EnrollService;
import com.ch.edukate.model.lecture.LectureService;
import com.ch.edukate.util.YoutubeUtil;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class WatchController {
	@Autowired
	private CourseService courseService;
	
	@Autowired
	private LectureService lectureService;
	
	@Autowired
	private EnrollService enrollService;
	
	@Autowired
	private AttendanceService attendanceService;
	
	@GetMapping("/watch/watchdraft")
    public String gowatchdraft(@RequestParam int course_id, Model model) {

        Course course = courseService.findByCourseId(course_id);
        List<Lecture> lectureList = lectureService.findByCourseId(course_id);

        // 첫 번째 강의를 기본 선택
        Lecture firstLecture = null;
        String embedUrl = null;

        if (lectureList != null && !lectureList.isEmpty()) {
            firstLecture = lectureList.get(0);
            embedUrl = YoutubeUtil.getEmbedUrl(firstLecture.getVideo_url());
        }

        model.addAttribute("courseByCourseId", course);
        model.addAttribute("lectureList", lectureList);
        model.addAttribute("lectureByLectureId", firstLecture);
        model.addAttribute("embedUrl", embedUrl);
        model.addAttribute("currentMenu", "mypage");
        model.addAttribute("currentSide", "watchdraft");
        
        return "management/watchdraft";
    }


	@GetMapping("/watch/coursehome")
	public String getCourseDetail(@RequestParam int course_id, Model model) {
		Course courseByCourseId =courseService.findByCourseId(course_id); 
		Integer courseId = courseByCourseId.getCourse_id();
		
		model.addAttribute("currentMenu", "mypage");
		model.addAttribute("currentSide", "coursehome");
		
		model.addAttribute("courseByCourseId", courseByCourseId); 		
		model.addAttribute("courseId", courseId);
		
		return "management/coursedetail";
	}
	
	@PostMapping("/watch/addattendance")
	@ResponseBody
	public Map<String, Object> registCourse(@RequestParam("lecture_id") int lectureId, HttpSession session) {
		Map<String, Object> result = new HashMap<>();

		Member loginMember = (Member) session.getAttribute("member");
		log.debug("로그인한 사람은 {}", loginMember);
		
		Lecture lecture = lectureService.findByLectureId(lectureId);

		Attendance attendance = new Attendance();
		attendance.setMember(loginMember);
		if (attendance.getMember() != null) {
	        log.debug("출석에 들어가있는 로그인한 사람은 {}", attendance.getMember().getMember_id());
	    } else {
	        log.debug("출석에 들어간 사람의 회원 정보가 없습니다.");
	    }
		
		attendance.setLecture(lecture);

		try {
			boolean isAlreadyAttend = attendanceService.countWatchedByMemberAndLecture(loginMember.getMember_id(), lectureId);
			
			if (isAlreadyAttend) {
				//attendanceService.updateAttendance(attendance);
				result.put("success", true);
				result.put("message", "이미 해당 강의를 시청하셨습니다.");
				return result;
			}
			
			attendanceService.registAttendance(attendance);
			result.put("success", true);
			result.put("message", "시청기록 추가 성공");
		} catch (Exception e) {
			e.printStackTrace();
			result.put("success", false);
			result.put("message", "시청기록 추가 실패");
		}
		return result;
	}
	
	@GetMapping("/watch/lecturelist")
	public String goPortfolio(@RequestParam("course_id") int course_id, Model model, HttpSession session) {
	    Member loginMember = (Member) session.getAttribute("member");
	    int member_id = loginMember.getMember_id();

Course courseByCourseId = courseService.findByCourseId(course_id);
	    Integer courseId = courseByCourseId.getCourse_id();
	    List<Lecture> lectureList = lectureService.findByCourseId(course_id);
	    List<Course> courseList = enrollService.findEnrollCoursesByMemberId(member_id);

	    Map<Integer, Set<Integer>> attendedLectureMap = new HashMap<>();
	    
	    for (Course course : courseList) {

	        course_id = course.getCourse_id();

	        List<Lecture> attendedLectures =
	            attendanceService.findAttendedLecturesByCourseAndMember(course_id, member_id);

	        Set<Integer> lectureIdSet = attendedLectures.stream()
	                .map(Lecture::getLecture_id)
	                .collect(Collectors.toSet());

	        attendedLectureMap.put(course_id, lectureIdSet);
	    }

 model.addAttribute("courseId", courseId);
	    model.addAttribute("courseByCourseId", courseByCourseId);
	    model.addAttribute("lectureList", lectureList);
	    model.addAttribute("courseList", courseList);
	    model.addAttribute("attendedLectureMap", attendedLectureMap);
	    model.addAttribute("currentMenu", "mypage");
	    model.addAttribute("currentSide", "watchlecture");
	    
	    return "/watch/lecturelist";
	}
	
	@GetMapping("/watch/watchlecture")
	public String gowatchlecture(@RequestParam int lecture_id, Model model) {

	    Lecture lectureByLectureId = lectureService.findByLectureId(lecture_id);
	    
	    // 1. 실제 DB 데이터가 담긴 Course 객체 가져오기
	    Course course = lectureByLectureId.getCourse(); 
	    List<Lecture> lectureList = lectureService.findByCourseId(course.getCourse_id());

	    // 2. 오늘 날짜와 마감일 비교 (isExpired)
	    LocalDate today = LocalDate.now();
	    boolean isExpired = false;
	    
	    if (course.getLast_day() != null) {
	        // 오늘 날짜가 마감일보다 이후(after)면 true
	        isExpired = today.isAfter(course.getLast_day());
	    }

	    String embedUrl = null;
	    if (lectureByLectureId != null) {           
	        embedUrl = YoutubeUtil.getEmbedUrl(lectureByLectureId.getVideo_url());
	    }
	    
	    log.debug("course 마지막 날짜는 {}", course.getLast_day());
	    log.debug("오늘 날짜는 {}", today);
	    log.debug("isExpired 값은 {}", isExpired);
	    
	    model.addAttribute("isExpired", isExpired); // 비교 결과 전달
	    model.addAttribute("courseByCourseId", course);
	    model.addAttribute("lectureList", lectureList);
	    model.addAttribute("lectureByLectureId", lectureByLectureId);
	    model.addAttribute("embedUrl", embedUrl);
	    model.addAttribute("currentMenu", "mypage");

	    return "watch/watchlecture";
	}
}
