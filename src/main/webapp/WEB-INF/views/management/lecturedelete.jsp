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

<h3 class="fw-bold text-danger mb-4">차시 삭제 확인</h3>

<form id="form1" method="post">
<input type="hidden" name="lecture_id"
value="<%=lecture.getLecture_id()%>">

<div class="mb-3">
<label class="form-label fw-semibold">차시</label>
<input type="text" class="form-control rounded-3"
value="<%= lecture.getLecture_order()%>" readonly>
</div>

<div class="mb-3">
<label class="form-label fw-semibold">제목</label>
<input type="text" class="form-control rounded-3"
value="<%=lecture.getTitle()%>" readonly>
</div>

<div class="mb-3">
<label class="form-label fw-semibold">URL</label>
<input type="text" class="form-control rounded-3"
value="<%=lecture.getVideo_url()%>" readonly>
</div>

<div class="mb-4">
<label class="form-label fw-semibold">요약</label>
<input type="text" class="form-control rounded-3"
value="<%=lecture.getPortfolio_summary()%>" readonly>
</div>

<div class="text-end">
<button type="button" onclick="location.href='/management/lecturelist?course_id=<%=lecture.getCourse().getCourse_id()%>'"
class="btn btn-outline-primary rounded-pill px-4">
취소
</button>
<button type="button"
class="btn btn-danger rounded-pill px-4">
삭제
</button>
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
<script>
var courseId = "${courseId}";

function deleteLecture() {
    $.ajax({
        url: "/management/lecture/delete",
        type: "POST",
        data: $("#form1").serialize(),
        success: function(result) {
            alert(result.message);
            location.href = "/management/lecturelist?course_id=" + courseId;
        },
        error: function(xhr) {
            alert("lecture 정보 삭제 실패");
        }
    });
}

$(() => {
	$("button.btn-danger").click(() => {
	    if (confirm("정말로 lecture 정보를 삭제시겠습니까?")) {
	        deleteLecture();
	    }
	});
});
</script>