<%@page import="com.ch.edukate.dto.Course"%>
<%@page import="com.ch.edukate.dto.Lecture"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Course course = (Course)request.getAttribute("courseByCourseId");
List<Lecture> lectureList = (List<Lecture>)request.getAttribute("lectureList");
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

<div class="card border-0 shadow-sm rounded-4">
<div class="card-header bg-white border-0 py-3">
<h4 class="fw-bold mb-0">
📚 <%= course.getTitle() %> 강의 목록
</h4>
</div>

<div class="card-body p-0">
<form id="lectureForm" method="post">
<input type="hidden" name="course_id" value="<%=course.getCourse_id()%>">

<div class="table-responsive">
<table class="table align-middle mb-0">
<thead class="table-light">
<tr>
<th>  </th>
<th style="width:80px;">차시</th>
<th>제목</th>
<th>포트폴리오 요약</th>
<th style="width:260px;">관리</th>
</tr>
</thead>
<tbody>
<%
if(lectureList != null){
for(Lecture lecture : lectureList){
%>
<tr>
<td>  </td>
<td class="fw-semibold"><%=lecture.getLecture_order()%></td>
<td><%=lecture.getTitle()%></td>
<td><%=lecture.getPortfolio_summary()%></td>
<td>
<a href="/management/lecture/detail?lecture_id=<%=lecture.getLecture_id()%>"
class="btn btn-outline-info btn-sm rounded-pill px-3">
상세
</a>

<a href="/management/lecture/editform?lecture_id=<%=lecture.getLecture_id()%>"
class="btn btn-outline-warning btn-sm rounded-pill px-3">
수정
</a>

<a href="/management/lecture/deleteform?lecture_id=<%=lecture.getLecture_id()%>"
class="btn btn-outline-danger btn-sm rounded-pill px-3">
삭제
</a>
</td>
</tr>
<%
}
}
%>
</tbody>
</table>
</div>

<div class="card-footer bg-white border-0 d-flex justify-content-between py-3">
<a href="/management/lectureregistform?course_id=<%=course.getCourse_id()%>"
class="btn btn-primary rounded-pill px-4">
+ 차시 추가
</a>
</div>

</form>
</div>
</div>

</div>
</div>
</div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>