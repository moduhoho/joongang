<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<div class="page-header text-center">
    <div class="container">
        <h1>회원가입 완료</h1>
        <p>이제 로그인을 진행해주세요</p>
    </div>
</div>

<div class="container pb-5 text-center">
    <div class="card card-custom p-5 mx-auto" style="max-width:500px;">

        <div class="display-4 text-success mb-3">
            <i class="fa fa-check-circle"></i>
        </div>

        <h3 class="fw-bold mb-3">회원이 되어 주셔서 감사합니다</h3>

        <a href="/member/loginform"
           class="btn btn-primary btn-pill mt-3 px-4">
            로그인 하러가기
        </a>

    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>