<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.ch.edukate.dto.Course"%>
<%
Course course=(Course)request.getAttribute("courseByCourseId");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<style>
/* 공통 Select 디자인 */
.custom-select-lg{
    border-radius:10px;
    padding:10px 15px;
    font-size:0.95rem;
    border:2px solid #e9ecef;
    box-shadow:0 2px 5px rgba(0,0,0,0.05);
    transition:all .2s;
}

.custom-select-lg:focus{
    border-color:#0d6efd;
    box-shadow:0 0 0 .15rem rgba(13,110,253,.15);
}

/* select wrapper */
.select-wrapper{
    position:relative;
}

.select-wrapper::after{
    content:"▼";
    position:absolute;
    right:15px;
    top:50%;
    transform:translateY(-50%);
    pointer-events:none;
    font-size:12px;
    color:#6c757d;
}

</style>
<section style="min-height: 90vh; background:#f4f6f9;">
<div class="container py-5">
<div class="row justify-content-center">
<div class="col-lg-7">

<div class="card shadow-sm border-0 rounded-4">
<div class="card-body p-5">

<h3 class="fw-bold text-center mb-4">강좌 수정</h3>

<form id="form1">
<input type="hidden" name="course_id" value="<%=course.getCourse_id()%>">

<div class="mb-4">
<label class="form-label fw-semibold">강좌 제목</label>
<input type="text" name="title" value="<%=course.getTitle()%>" class="form-control rounded-3">
</div>

<div class="mb-4">
<label class="form-label fw-semibold">강좌 상세</label>
<input type="text" name="description" value="<%=course.getDescription()%>" class="form-control rounded-3">
</div>

<div class="mb-4">
<label class="form-label fw-semibold">카테고리</label>
<div class="select-wrapper">
<select class="form-select custom-select-lg" name="category.category_id"></select>
</div>
</div>

<div class="row">
<div class="col-md-6 mb-4">
<label class="form-label fw-semibold">강좌 시작일</label>
<input type="date" name="start_day" value="<%=course.getStart_day()%>" class="form-control rounded-3">
</div>

<div class="col-md-6 mb-4">
<label class="form-label fw-semibold">강좌 종료일</label>
<input type="date" name="last_day" value="<%=course.getLast_day()%>" class="form-control rounded-3">
</div>
</div>

<div class="d-flex justify-content-end gap-2">
<button type="button" class="btn btn-outline-secondary px-4"
        onclick="location.href='/management'">
취소
</button>
<button type="button" class="btn btn-primary px-4">
수정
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
var currentCategoryId = "<%=course.getCategory().getCategory_id()%>";
var courseId = "${courseId}";

function printCategory(title, list){
    let tag = "<option value=''>"+ title + "</option>";

    for(let i=0; i<list.length; i++){
        let selected = "";

        if(list[i].category_id == currentCategoryId){
            selected = "selected";
        }

        tag += "<option value='"+list[i].category_id+"' "+selected+">"
                + list[i].category_name +
               "</option>";
    }

    $("select[name='category.category_id']").html(tag);
}
	 
	 
 	function getCategory(){
    $.ajax({
        url:"/management/category/list",
        method:"GET",
        success:function(result){
            printCategory("카테고리 선택", result);
        }
    });
}

	$(document).ready(function(){
	    getCategory();
	});
	
	
function editCourse(){
$.ajax({
                url: "/management/editCourse",
                type: "POST",
                data: $("#form1").serialize(),
                success: function (result) {
                	if(result.success) {
                        alert(result.message);
                        location.href = "/management";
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

$("button.btn-primary").click(function () {
	editCourse();
        });

</script>