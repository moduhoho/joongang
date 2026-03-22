<%@page import="com.ch.edukate.dto.Course"%>
<%@page import="com.ch.edukate.dto.Lecture"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Course course = (Course)request.getAttribute("courseByCourseId");
List<Lecture> lectureList = (List<Lecture>)request.getAttribute("lectureList");
Lecture lecture = (Lecture)request.getAttribute("lectureByLectureId");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>
<section style="min-height: 90vh; background:#f4f6f9;">
<div class="container py-5">
<div class="row">

<div class="col-lg-3 mb-4">
<%@ include file="/WEB-INF/views/main/inc/courseDetailSidebar.jsp" %>
</div>

<div class="col-lg-9">

<div class="card shadow-sm border-0 rounded-4">
<div class="card-body p-5">

<h3 class="fw-bold mb-4">차시 상세</h3>

<ul class="list-group list-group-flush">
<li class="list-group-item"><strong>차시:</strong> <%= lecture.getLecture_order() %></li>
<li class="list-group-item"><strong>제목:</strong> <%= lecture.getTitle() %></li>
<li class="list-group-item"><strong>URL:</strong> <%= lecture.getVideo_url() %></li>
<li class="list-group-item"><strong>요약:</strong> <%= lecture.getPortfolio_summary()%></li>
</ul>

<div class="text-end">
<button type="button" onclick="location.href='/management/lecturelist?course_id=<%=lecture.getCourse().getCourse_id()%>'"
class="btn btn-outline-primary rounded-pill px-4">
강의 목록으로 돌아가기
</button>
</div>

</div>
</div>

</div>
</div>
</div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>