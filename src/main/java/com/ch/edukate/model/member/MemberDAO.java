package com.ch.edukate.model.member;

import java.util.List;

import com.ch.edukate.dto.Member;

public interface MemberDAO {
	public void insert(Member member);
	public void delete(Member member);	
	public Member findByNameAndEmail(Member member);
	public Member findByIdNameEmail(Member member);
	public Member findByMemberId(int member_id);
	public List selectAll();//모든 레코드 가져오기		
	public void update(Member member);
	public void updateexceptpw(Member member);
	public int updatePassword(Member member);
	public Member loginByIdPw(Member member);
	public boolean existsById(String id);
	
	public int updateRole(Member member);
}
