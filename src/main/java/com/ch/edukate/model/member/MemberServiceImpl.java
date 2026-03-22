package com.ch.edukate.model.member;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ch.edukate.dto.Member;
import com.ch.edukate.exception.MemberException;
import com.ch.edukate.util.MailSender;
import com.ch.edukate.util.ShaManager;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class MemberServiceImpl implements MemberService{
	@Autowired
	private MemberDAO memberDAO;
	
	@Autowired
	private MailSender mailSender;
	
	@Override
	@Transactional
	public void registOrUpdate(Member member) {
		String hashedPassword = ShaManager.getHash(member.getPw()); 
		member.setPw(hashedPassword);
		
		boolean isExist = memberDAO.existsById(member.getId());

	    if (!isExist) {
	    	member.setRole("student");
	    	memberDAO.insert(member);
	        log.debug("신규 회원 가입 처리");
	    } else {
	        memberDAO.update(member);
	        log.debug("기존 회원 업데이트 처리");
	    }
	}


	@Override
	@Transactional
	public void changeRole(int memberId, String role) {
	    Member member = new Member();
	    member.setMember_id(memberId);
	    member.setRole(role);
	    
	    int result = memberDAO.updateRole(member);
	    if (result == 0) {
	        throw new MemberException("역할 변경에 실패했습니다.");
	    }
	    log.debug("회원 ID {}의 역할을 {}로 변경 완료", memberId, role);
	}
	
	@Override
	public Member login(Member member) {
		return memberDAO.loginByIdPw(member);
	}

	@Override
	public void update(Member member) {
		memberDAO.update(member);
		 log.debug("회원정보 수정 완료");
	}

	@Override
	public void delete(Member member) {
		 memberDAO.delete(member);
	}

	@Override
	@Transactional
	public void changePassword(int memberId, String currentPw, String newPw) {
		 Member member = new Member();
		 member.setMember_id(memberId);

		    Member dbMember = memberDAO.findByMemberId(memberId);

		    if (dbMember == null) {
		        throw new MemberException("회원 정보를 찾을 수 없습니다.");
		    }

		   
		    if (!dbMember.getPw().equals(currentPw)) {
		        throw new MemberException("현재 비밀번호가 일치하지 않음");
		    }


		    Member updateMember = new Member();
		    updateMember.setMember_id(memberId);
		    updateMember.setPw(newPw);

		    memberDAO.updatePassword(updateMember);

		    log.debug("비밀번호 변경 완료");
	}

	@Override
	public Member findByMemberId(int member_id) {
	    return memberDAO.findByMemberId(member_id);
	}

	@Override
	public boolean existsById(String id) {
		return memberDAO.existsById(id);
	}


	@Override
	public Member findByNameAndEmail(Member member) {
		return memberDAO.findByNameAndEmail(member);
	}


	@Override
	public Member findByIdNameEmail(Member member) {
		return memberDAO.findByIdNameEmail(member);
	}


	@Override
	public List getMemberList() {
		return memberDAO.selectAll();
	}


	@Override
	public void updateexceptpw(Member member) {
		memberDAO.updateexceptpw(member);
		 log.debug("회원정보 수정 완료");
		
	}

}
