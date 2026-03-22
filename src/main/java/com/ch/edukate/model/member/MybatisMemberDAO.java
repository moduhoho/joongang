package com.ch.edukate.model.member;


import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.ch.edukate.dto.Member;
import com.ch.edukate.exception.MemberException;

import lombok.extern.slf4j.Slf4j;


@Repository
@Slf4j
public class MybatisMemberDAO implements MemberDAO {
	@Autowired
	private SqlSessionTemplate sqlSessionTemplate;
	
	
	@Override
	public void insert(Member member) throws MemberException {
		
		try {
			sqlSessionTemplate.insert("Member.insert", member);
		} catch (Exception e) {
			
			e.printStackTrace();
			throw new MemberException("회원 등록 실패", e);
		}
	}

	@Override
	public void update(Member member) throws MemberException{
		try {
			sqlSessionTemplate.update("Member.update", member);
		} catch (Exception e) {
			e.printStackTrace();
			throw new MemberException("회원정보 수정 실패", e);
		}
		
	}

	@Override
	public Member loginByIdPw(Member member) {	
		return sqlSessionTemplate.selectOne("Member.loginByIdPw", member);
	}


	@Override
	public Member findByMemberId(int member_id) {
	    return sqlSessionTemplate.selectOne("Member.findByMemberId", member_id);
	}

	@Override
	public int updatePassword(Member member) {
	    return sqlSessionTemplate.update("Member.updatePassword", member);
	}

	@Override
	public void delete(Member member) throws MemberException{
		try {
	        sqlSessionTemplate.delete("Member.delete", member);
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new MemberException("회원 탈퇴 실패", e);
	    }
		
	}


	@Override
	public boolean existsById(String id) {
		int count = sqlSessionTemplate.selectOne(
                "Member.existsById", id
        );
        return count > 0;
	}


	@Override
	public Member findByNameAndEmail(Member member) {
		return sqlSessionTemplate.selectOne("Member.findByNameAndEmail", member);
	}


	@Override
	public Member findByIdNameEmail(Member member) {
		return sqlSessionTemplate.selectOne("Member.findByIdNameEmail", member);
	}


	@Override
	public List selectAll() {
		return sqlSessionTemplate.selectList("Member.selectAll");
	}
	
	@Override
	public int updateRole(Member member) {
	    try {
	        return sqlSessionTemplate.update("Member.updateRole", member);
	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new MemberException("역할 수정 실패", e);
	    }
	}

	@Override
	public void updateexceptpw(Member member) throws MemberException {
		try {
			sqlSessionTemplate.update("Member.updateexceptpw", member);
		} catch (Exception e) {
			e.printStackTrace();
			throw new MemberException("회원정보 수정 실패", e);
		}
		
	}
}