package com.ch.edukate.model.member;

import java.util.List;

import com.ch.edukate.dto.Member;

public interface MemberService {
	public void registOrUpdate(Member member);
	public Member login(Member member);
	public Member findByMemberId(int member_id);
	public void update(Member member);
	public void updateexceptpw(Member member);
	public void changePassword(int memberId, String currentPw, String newPw);
	public void delete(Member member);
	public boolean existsById(String id);
	public Member findByNameAndEmail(Member member);
	public Member findByIdNameEmail(Member member);
	public List getMemberList();//모든 목록 가져오기
	public void changeRole(int memberId, String role);
}
