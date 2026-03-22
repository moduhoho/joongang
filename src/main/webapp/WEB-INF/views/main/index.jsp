<%@page import="com.ch.edukate.dto.Course"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
List<Course> topCoursesList = (List<Course>)request.getAttribute("topCoursesList");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<style>
.hero-section {
    padding: 120px 0;
    background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
}
.hero-title {
    font-size: 3.5rem;
    font-weight: 800;
    letter-spacing: -1px;
    line-height: 1.2;
}
.hero-sub {
    font-size: 1.2rem;
    color: #6c757d;
}
.course-box {
    border: none;
    border-radius: 24px;
    transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
    background: #fff;
}
.course-box:hover {
    transform: translateY(-10px);
    box-shadow: 0 20px 40px rgba(0,0,0,0.1) !important;
}
.rank-badge {
    width: 40px;
    height: 40px;
    background: #0d6efd;
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 12px;
    font-weight: bold;
    margin-bottom: 1rem;
}
</style>

<section class="hero-section">
    <div class="container text-center">
        <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-bold mb-3">Online Learning Platform</span>
        <h1 class="hero-title mb-4">학습 과정이<br><span class="text-primary">자산이 되는 </span>강의</h1>
        <p class="hero-sub mb-5">수강 기록부터 포트폴리오까지, 당신의 모든 학습 과정을 가치 있게 만듭니다.</p>
        <div class="d-flex justify-content-center gap-3">
            <a href="/courses" class="btn btn-primary px-5 py-3 rounded-pill fw-bold shadow">강좌 둘러보기</a>
        </div>
    </div>
</section>

<div class="container py-5 my-5">
    <div class="d-flex align-items-center justify-content-center mb-5">
        <hr class="flex-grow-1 d-none d-md-block">
        <h2 class="fw-bold px-4">🏆 지금 뜨는 인기 강좌</h2>
        <hr class="flex-grow-1 d-none d-md-block">
    </div>
    
    <div class="row g-4 justify-content-center">
        <% if (topCoursesList != null) {
            int rank = 1;
            for (Course course : topCoursesList) {
                String cName = (course.getCategory() != null) ? course.getCategory().getCategory_name() : "미분류";
        %>
        <div class="col-lg-4 col-md-6">
            <a href="/courses/coursedetail?course_id=<%= course.getCourse_id() %>" class="text-decoration-none">
                <div class="course-box shadow-sm p-4 h-100">
                    <div class="rank-badge shadow-sm">#<%= rank %></div>
                    <span class="text-primary small fw-bold"><%= cName %></span>
                    <h4 class="fw-bold text-dark mt-2 mb-3"><%= course.getTitle() %></h4>
                    <div class="d-flex align-items-center text-muted small mt-auto">
                        <i class="bi bi-calendar3 me-2"></i>
                        <%= course.getStart_day() %> ~ <%= course.getLast_day() %>
                    </div>
                </div>
            </a>
        </div>
        <% rank++; } } %>
    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>