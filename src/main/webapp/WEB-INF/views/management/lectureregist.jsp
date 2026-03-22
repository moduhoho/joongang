<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.ch.edukate.dto.Lecture"%>
<%@page import="com.ch.edukate.dto.Course"%>
<%@page import="java.util.List"%>
<%
Course course = (Course)request.getAttribute("courseByCourseId");
List<Lecture> lectureList = (List<Lecture>)request.getAttribute("lectureList");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>
<section style="min-height: 90vh; background:#f4f6f9;">
<div class="container py-5">
<div class="row justify-content-center">
<div class="col-lg-7">

<div class="card shadow-sm border-0 rounded-4">
<div class="card-body p-5">

<h3 class="fw-bold text-center mb-4">차시 추가</h3>

<form id="form1">

<input type="hidden" name="course_id" value="${courseId}">

<div class="mb-4">
<label class="form-label fw-semibold">차시</label>
<input type="text" id="lecture_order" name="lecture_order"
class="form-control rounded-3"
value="${lectureList != null && !lectureList.isEmpty() ? lectureList.size() + 1 : 1}"
readonly>
</div>

<div class="mb-4">
<label class="form-label fw-semibold">학습 제목</label>
<input type="text" id="title" name="title"
class="form-control rounded-3">
</div>

<div class="mb-4">
<label class="form-label fw-semibold">유튜브 링크</label>
<input type="text" id="video_url" name="video_url"
class="form-control rounded-3">
</div>

<div class="mb-4">
<label class="form-label fw-semibold">포트폴리오 요약</label>
<input type="text" id="portfolio_summary" name="portfolio_summary"
class="form-control rounded-3">
</div>

<div class="d-flex justify-content-end gap-2">
<button type="button"
class="btn btn-outline-secondary px-4"
onclick="location.href='/management/lecturelist?course_id=${courseId}'">
취소
</button>

<button type="button"
id="bt_regist"
class="btn btn-primary px-4">
추가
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

function registLecture(){
$.ajax({
                url: "/management/registLecture",
                type: "POST",
                data: $("#form1").serialize(),
                success: function (result) {
                	if(result.success) {
                        alert(result.message);
                        location.href = "/management/lecturelist?course_id=" + courseId;
                    } else {
                        alert(result.message); // 실패 시 alert만
                        // 필요하면 입력창 포커스도 줄 수 있음
                    }
                },
                error: function (xhr) {
                	alert("서버 오류가 발생했습니다.");
                }
            });
}

$("#bt_regist").click(function () {
	registLecture();
        });

</script>