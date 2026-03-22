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
import org.springframework.web.client.RestTemplate;

import com.ch.edukate.dto.Category;
import com.ch.edukate.dto.Course;
import com.ch.edukate.dto.Lecture;
import com.ch.edukate.dto.Member;
import com.ch.edukate.model.attendance.AttendanceService;
import com.ch.edukate.model.category.CategoryService;
import com.ch.edukate.model.course.CourseService;
import com.ch.edukate.model.enrollment.EnrollService;
import com.ch.edukate.model.lecture.LectureService;
import com.ch.edukate.model.member.MemberService;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class ManagementController {
	@Autowired
	private RestTemplate restTemplate;
	
	@Autowired
	private CourseService courseService;
	
	@Autowired
	private LectureService lectureService;
	
	@Autowired
	private CategoryService categoryService;
	
	@Autowired
	private AttendanceService attendanceService;
	
	@Autowired
	private EnrollService enrollService;
	
	@GetMapping("/management")
	public String goMyPage(Model model, HttpSession session) {
		Member loginMember = (Member) session.getAttribute("member");
		
		model.addAttribute("currentMenu", "mypage");
		model.addAttribute("currentSide", "main");
		 
		List<Course> courseList = courseService.findByTeacher(loginMember.getMember_id());

		model.addAttribute("courseList", courseList);
		model.addAttribute("courseCount", courseList.size()); // JSP에서 총 강의 수 표시
		return "management/mycourselist";
	}
	

	
	@GetMapping("/management/courseregistform")
	public String addCourse(Model model) {
		// 현재페이지를 마이페이지로 설정
		 model.addAttribute("currentMenu", "mypage");
		 model.addAttribute("currentSide", "addcourse");
		 
		return "management/courseregist";
	}
	
	@PostMapping("/management/registCourse")
	@ResponseBody
	public Map<String, Object> registCourse(Course course, HttpSession session) {
	    Map<String, Object> result = new HashMap<>();
	    Member loginMember = (Member) session.getAttribute("member");
	    course.setMember(loginMember);
	    
	    try {
	        courseService.registCourse(course);
	        result.put("success", true);
	        result.put("message", "강의 추가 성공");
	    } catch (Exception e) {
	        e.printStackTrace();
	        result.put("success", false);
	        result.put("message", "강의 추가 실패");
	    }
	    return result;
	}
	
	@GetMapping("/management/courseeditform")
	public String editCourse(@RequestParam int course_id, Model model) {
		// 현재페이지를 마이페이지로 설정
		 model.addAttribute("currentMenu", "mypage");
		 Course courseByCourseId =courseService.findByCourseId(course_id); 		
		model.addAttribute("courseByCourseId", courseByCourseId); 		
		 
		return "management/coursedetailedit";
	}
	
	@PostMapping("/management/editCourse")
	@ResponseBody
	public Map<String, Object> editCourse(Course course) {

	    Map<String, Object> result = new HashMap<>();

	    try {
	        Course dbCourse = courseService.findByCourseId(course.getCourse_id());

	        if (dbCourse == null) {
	            result.put("success", false);
	            result.put("message", "존재하지 않는 강의입니다.");
	            return result;
	        }

	        if (course.getTitle() != null && !course.getTitle().isEmpty())
	            dbCourse.setTitle(course.getTitle());

	        if (course.getDescription() != null && !course.getDescription().isEmpty())
	            dbCourse.setDescription(course.getDescription());

	        if (course.getStart_day() != null)
	            dbCourse.setStart_day(course.getStart_day());

	        if (course.getLast_day() != null)
	            dbCourse.setLast_day(course.getLast_day());

	        if (course.getCategory() != null &&
	            course.getCategory().getCategory_id() != 0) {

	            dbCourse.getCategory()
	                    .setCategory_id(course.getCategory().getCategory_id());
	        }

	        courseService.updateCourse(dbCourse);

	        result.put("success", true);
	        result.put("message", "강의 수정 성공");

	    } catch (Exception e) {
	        e.printStackTrace();
	        result.put("success", false);
	        result.put("message", "강의 수정 실패");
	    }

	    return result;
	}
	
	@GetMapping("/management/successregist")
	public String successRegistCourse(Model model) {
		// 현재페이지를 마이페이지로 설정
		 model.addAttribute("currentMenu", "mypage");
		 
		return "management/suc_registcourse";
	}
	
	@GetMapping("/management/lecturelist")
	public String listLecture(@RequestParam int course_id, Model model) {

	    Course courseByCourseId = courseService.findByCourseId(course_id);
	    Integer courseId = courseByCourseId.getCourse_id();
	    List<Lecture> lectureList = lectureService.findByCourseId(course_id);

	    model.addAttribute("courseId", courseId);
	    model.addAttribute("courseByCourseId", courseByCourseId);
	    model.addAttribute("lectureList", lectureList);
	    model.addAttribute("currentMenu", "mypage");
	    model.addAttribute("currentSide", "addlecture");

	    return "management/lecturelist";
	}

	@GetMapping("/management/lectureregistform")
	public String addLecture(@RequestParam("course_id") Integer courseId, Model model) {
		model.addAttribute("courseId", courseId);
		 model.addAttribute("currentMenu", "mypage");
		 List<Lecture> lectureList = lectureService.findByCourseId(courseId);
		    
		    model.addAttribute("lectureList", lectureList);
		    
		return "management/lectureregist";
	}
	
	@PostMapping("/management/registLecture")
	@ResponseBody
	public Map<String, Object> registLecture(Lecture lecture, @RequestParam("course_id") Integer courseId) {
	    Map<String, Object> result = new HashMap<>();
	    Course course = new Course();
	    course.setCourse_id(courseId);

	    lecture.setCourse(course);
    
	    try {
	    	 Integer lectureCount = lectureService.countByCourseId(courseId);
	    	if (lectureCount == null) {
	    		lectureCount = 0;
	        }
	        lecture.setLecture_order(lectureCount + 1); // 자동 +1
	        
	        lectureService.registLecture(lecture);
	        result.put("success", true);
	        result.put("message", "주차별 학습 추가 성공");
	    } catch (Exception e) {
	        e.printStackTrace();
	        result.put("success", false);
	        result.put("message", "주차별 학습 추가 실패");
	    }
	    return result;
	}
	
	@GetMapping("/management/lecture/detail")
	public String getLectureDetail(@RequestParam int lecture_id, Model model) {
	
		Lecture lectureByLectureId = lectureService.findByLectureId(lecture_id);
		Integer courseId = lectureByLectureId.getCourse().getCourse_id();
		
		 model.addAttribute("currentMenu", "mypage");
		 model.addAttribute("currentSide", "addlecture");
		model.addAttribute("courseId", courseId);
		model.addAttribute("lectureByLectureId", lectureByLectureId); 		
		return "management/lecturedetail";
	}
	
	@GetMapping("/management/lecture/editform")
	public String editForm(Lecture lecture,  Model model) {
	    Lecture lectureByLectureId = lectureService.findByLectureId(lecture.getLecture_id());
	    Integer courseId = lectureByLectureId.getCourse().getCourse_id();
	    
	    model.addAttribute("currentMenu", "mypage");
		model.addAttribute("currentSide", "addlecture");
	    model.addAttribute("courseId", courseId);
	    model.addAttribute("lectureByLectureId", lectureByLectureId);
	    return "management/lectureedit"; // 수정 JSP
	}

	// 수정 처리 (POST)
	@PostMapping("/management/lecture/edit")
	@ResponseBody
    public Map<String, String> update(Lecture lecture) {
        Map<String, String> result = new HashMap();
        try {
        	 Lecture dbLecture = lectureService.findByLectureId(lecture.getLecture_id());

             if (dbLecture == null) {
                 result.put("message", "존재하지 않는 강의입니다.");
                 return result;
             }

             // form 입력이 null이면 기존 값, form 입력 있으면 해당 값
             if (lecture.getTitle() != null && !lecture.getTitle().isEmpty()) dbLecture.setTitle(lecture.getTitle());
             if (lecture.getVideo_url() != null && !lecture.getVideo_url().isEmpty()) dbLecture.setVideo_url(lecture.getVideo_url());
             if (lecture.getPortfolio_summary() != null && !lecture.getPortfolio_summary().isEmpty()) dbLecture.setPortfolio_summary(lecture.getPortfolio_summary());
            
             lectureService.update(dbLecture);

             result.put("message", "lecture 정보 수정 성공");
         } catch (Exception e) {
             e.printStackTrace();
             result.put("message", "lecture 정보 수정 실패");
         }

        return result;
    }
	
	@GetMapping("/management/lecture/deleteform")
	public String deleteForm(Lecture lecture,  Model model) {
	    Lecture lectureByLectureId = lectureService.findByLectureId(lecture.getLecture_id());
	    Integer courseId = lectureByLectureId.getCourse().getCourse_id();
	    
	    model.addAttribute("currentMenu", "mypage");
		model.addAttribute("currentSide", "addlecture");
		
	    model.addAttribute("courseId", courseId);
	    model.addAttribute("lectureByLectureId", lectureByLectureId);
	    return "management/lecturedelete";
	}
	
	@PostMapping("/management/lecture/delete")
	@ResponseBody
	    public Map<String, String> delete(Lecture lecture) {
        	Map<String, String> result = new HashMap();

        	Lecture dbLecture = lectureService.findByLectureId(lecture.getLecture_id());
	               
	        try {
	            lectureService.deleteLecture(dbLecture);
	            result.put("message", "lecture 정보 삭제 성공");
	        } catch (Exception e) {
	            e.printStackTrace();
	            result.put("message", "lecture 정보 삭제 실패");
	        }
	        return result;
	       
	}
	
	@PostMapping("/management/deleteAllCourse")
	@ResponseBody
	public Map<String, Object> deleteAllCourse(
	        @RequestParam("course_ids") List<Integer> courseIds){

	    Map<String,Object> result = new HashMap<>();

	    try{
	        for(Integer courseId : courseIds){

	            // 1 attendance 삭제
	            attendanceService.deleteAttendanceByCourseId(courseId);

	            // 2 lecture 삭제
	            lectureService.deleteByCourseId(courseId);

	            // 3 enroll 삭제
	            enrollService.deleteEnrollByCourseId(courseId);

	            // 4 course 삭제
	            Course course = new Course();
	            course.setCourse_id(courseId);

	            courseService.deleteCourse(course);
	        }

	        result.put("success", true);
	        result.put("message", "강좌 삭제 성공");

	    }catch(Exception e){
	        e.printStackTrace();
	        result.put("success", false);
	        result.put("message", "삭제 중 오류가 발생했습니다.");
	    }

	    return result;
	}
	
	@GetMapping("/management/category/list")
	@ResponseBody
	public List<Category> getList(){
		return categoryService.getList();
	}
	
	
}
