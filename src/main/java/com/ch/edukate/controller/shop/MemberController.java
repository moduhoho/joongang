package com.ch.edukate.controller.shop;

import java.net.URLEncoder;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.LinkedMultiValueMap;
import org.springframework.util.MultiValueMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.ModelAndView;

import com.ch.edukate.dto.Member;
import com.ch.edukate.exception.MemberException;
import com.ch.edukate.model.attendance.AttendanceService;
import com.ch.edukate.model.enrollment.EnrollService;
import com.ch.edukate.model.member.MemberService;
import com.ch.edukate.util.ShaManager;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
public class MemberController {
	@Autowired
	private RestTemplate restTemplate;
	
	@Autowired
	private MemberService memberService;
	
	@Autowired
	private AttendanceService attendanceService;
	
	@Autowired
	private EnrollService enrollService;

	@GetMapping("/member/registform")
	public String getRegistForm(Model model) {
		// 현재페이지를 회원가입으로 설정
		//model.addAttribute("currentMenu", "regist");
		return "main/member/memregist";
	}
	
	@PostMapping("/member/checkId")
	@ResponseBody
	public Map<String, Object> checkId(@RequestParam String id) {

	    Map<String, Object> result = new HashMap<>();

	    boolean exists = memberService.existsById(id);

	    if (exists) {
	        result.put("success", false);
	        result.put("message", "이미 사용 중인 아이디입니다.");
	    } else {
	        result.put("success", true);
	        result.put("message", "사용 가능한 아이디입니다.");
	    }

	    return result;
	}
	
	@GetMapping("/member/successregist")
	public String getSuccessRegist(Model model) {
		model.addAttribute("currentMenu", "regist");
		return "main/member/suc_memregist";
	}
	
	@GetMapping("/member/failregist")
	public String getFailRegist(Model model) {
		return "main/member/fail_memregist";
	}
	
	@GetMapping("/member/successlogin")
	public String getSuccessLogin(Model model) {
		return "main/member/suc_login";
	}

	@PostMapping("/member/regist")
	@ResponseBody
	public Map<String, Object> regist(
	        Member member,
	        @RequestParam("pw-repeat") String pwRepeat
	) {
	    Map<String, Object> result = new HashMap<>();

	    // 비밀번호 확인
	    if (!member.getPw().equals(pwRepeat)) {
	        result.put("success", false);
	        result.put("message", "비밀번호가 일치하지 않습니다.");
	        return result;
	    }

	    try {
	        memberService.registOrUpdate(member);
	        result.put("success", true);
	        result.put("message", "회원가입 성공");
	    } catch (Exception e) {
	        e.printStackTrace();
	        result.put("success", false);
	        result.put("message", "회원가입 실패");
	    }

	    return result;
	}


	@GetMapping("/member/loginform")
	public String getLoginForm(Model model) {
		model.addAttribute("currentMenu", "login");
		return "main/member/login";
	}

		
	@PostMapping("/member/login")
	@ResponseBody
	public Map<String, Object> login(Member member, HttpSession session) {

	    Map<String, Object> result = new HashMap<>();

	    String hashedPassword = ShaManager.getHash(member.getPw()); // 비밀번호를 SHA-256으로 해시화
	    member.setPw(hashedPassword);
	    
	    Member loginMember = memberService.login(member);

	    if (loginMember != null) {
	        session.setAttribute("member", loginMember);
	        result.put("success", true);
	        result.put("type", "MEMBER");
	        result.put("message", "로그인 성공");
	        return result;
	    }

	    result.put("success", false);
	    result.put("message", "아이디 또는 비밀번호가 올바르지 않습니다.");
	    return result;
	}

	 @GetMapping("/member/getMember")
	    @ResponseBody
	    public Map<String, Object> getMember(@RequestParam("memberId") int member_id) {
	        Map<String, Object> result = new HashMap<>();

	        try {
	            Member member = memberService.findByMemberId(member_id);

	            if (member != null) {
	                result.put("success", true);
	                result.put("member_id", member.getMember_id());
	                result.put("id", member.getId());
	                result.put("name", member.getName());
	                result.put("email", member.getEmail());
	                // 비밀번호는 반환하지 않음
	            } else {
	                result.put("success", false);
	                result.put("message", "회원 정보를 찾을 수 없습니다.");
	            }

	        } catch (Exception e) {
	            result.put("success", false);
	            result.put("message", "서버 오류가 발생했습니다.");
	            e.printStackTrace();
	        }

	        return result;
	    }

	//로그아웃 요청 처리
	@GetMapping("/member/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/"; //메인 페이지로 재접속
	}

	@GetMapping("/member/findidform")
	public String goFindId(Model model) {
		// 현재페이지를 회원가입으로 설정
		model.addAttribute("currentMenu", "login");
		return "main/member/findid";
	}
	
	@PostMapping("/member/findId")
	@ResponseBody
	public Map<String, Object> findId(Member member) {

	    Map<String, Object> result = new HashMap<>();

	    Member findIdMember = memberService.findByNameAndEmail(member);

	    if (findIdMember != null) {
	        result.put("success", true);
	        result.put("id", findIdMember.getId());
	    } else {
	        result.put("success", false);
	        result.put("message", "일치하는 회원 정보가 없습니다.");
	    }

	    return result;
	}
	
	@GetMapping("/member/findpwform")
	public String goFindPw(Model model) {
		// 현재페이지를 회원가입으로 설정
		model.addAttribute("currentMenu", "login");
		return "main/member/findpw";
	}

	@PostMapping("/member/findPw")
	@ResponseBody
	public Map<String, Object> findPw(Member member) {

		Map<String, Object> result = new HashMap<>();

	    // 사용자 정보 조회
	    Member findPwMember = memberService.findByIdNameEmail(member);

	    if (findPwMember != null) {
	        // 임시 비밀번호 생성
	        String temporaryPw = generateTemporaryPassword();

	        // 임시 비밀번호를 DB에 저장 (비밀번호 해시화 후 저장)
	        String hashedTemporaryPw = ShaManager.getHash(temporaryPw);
	        findPwMember.setPw(hashedTemporaryPw); // 임시 비밀번호 설정

	        // 비밀번호 변경 요청 메시지
	        memberService.update(findPwMember); // pw바뀌는 update mapper가 얘라서 했음.
	      
	        result.put("success", true);
	        result.put("message", "회원님의 임시 비밀번호는" + temporaryPw + "입니다. 로그인 후 즉시 비밀번호를 변경해주세요.");
	    } else {
	        result.put("success", false);
	        result.put("message", "일치하는 회원 정보가 없습니다.");
	    }

	    return result;
	}
	
	private String generateTemporaryPassword() {
	    String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
	    StringBuilder password = new StringBuilder();
	    Random rand = new Random();
	    for (int i = 0; i < 8; i++) {
	        password.append(characters.charAt(rand.nextInt(characters.length())));
	    }
	    return password.toString();
	}
	
	@GetMapping("/mypage/updateform")
	public String updateForm(Model model) {
		model.addAttribute("currentMenu", "mypage");     
	    model.addAttribute("currentSide", "updateform");
		
	    return "mypage/memupdate";
	}

	@PostMapping("/member/update")
	@ResponseBody
	public Map<String, String> update(Member member, HttpSession session) {
	    Map<String, String> result = new HashMap<>();
	    Member loginMember = (Member) session.getAttribute("member");
	    try {
	        //세션의 member_id 사용
	        member.setMember_id(loginMember.getMember_id());
	        memberService.updateexceptpw(member);
	        //다시 조회할 때도 member_id로 조회
	        Member updatedMember =memberService.findByMemberId(loginMember.getMember_id());
	        session.setAttribute("member", updatedMember);
	        result.put("message", "회원 정보 수정 성공");
	    } catch (Exception e) {
	        e.printStackTrace();
	        result.put("message", "회원 정보 수정 실패");
	    }
	    return result;
	}

	@PostMapping("/member/delete")
	@ResponseBody
	public Map<String, String> delete(HttpSession session) {

	    Member member = (Member) session.getAttribute("member");
	    Map<String, String> result = new HashMap<>();

	    int member_id = member.getMember_id();
	    
	    try {
	    	attendanceService.deleteAttendanceByMemberId(member_id);
	    	
	    	enrollService.deleteEnrollByMemberId(member_id);
	    	
	        memberService.delete(member);

	        session.invalidate();  

	        result.put("success", "true");
	        result.put("message", "회원 탈퇴 성공");

	    } catch (Exception e) {

	        e.printStackTrace();

	        result.put("success", "false");
	        result.put("message", "탈퇴 중 오류가 발생했습니다.");
	    }

	    return result;
	}
	
	@PostMapping("/member/checkCurrentPw")
	@ResponseBody
	public Map<String, Object> checkCurrentPw(@RequestParam String currentPw, HttpSession session) {
		Member member = (Member) session.getAttribute("member");
	    Map<String, Object> result = new HashMap<>();

	    String hashedCurrentPw = ShaManager.getHash(currentPw);
	    Member dbMember = memberService.login(member); // 로그인 기반으로 멤버 조회

	    if (!dbMember.getPw().equals(hashedCurrentPw)) {
	        result.put("status", "fail");
	        result.put("message", "현재 비밀번호가 일치하지 않습니다.");
	    } else {
	        result.put("status", "success");
	        result.put("message", "비밀번호 확인 완료!");
	    }

	    return result;
	}

	
	@PostMapping("/member/password")
	@ResponseBody
	public Map<String, String> changePassword(@RequestParam String currentPw, @RequestParam String newPw, HttpSession session) {

		Member member = (Member) session.getAttribute("member");
	    Map<String, String> result = new HashMap();
	    
	    try {
	    	 String hashedCurrentPw = ShaManager.getHash(currentPw);

	         // 새로운 비밀번호를 해시화하여 변경
	         String hashedNewPw = ShaManager.getHash(newPw);

	         memberService.changePassword(
	             member.getMember_id(),
	             hashedCurrentPw,
	             hashedNewPw
		    );
		    result.put("message", "비밀번호가 변경되었습니다.");
        } catch (Exception e) {
            e.printStackTrace();
            result.put("message", "비밀번호 변경 실패");
        }
    
    return result;
	}
}













