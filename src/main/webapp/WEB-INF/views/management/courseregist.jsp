<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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

<h3 class="fw-bold text-center mb-4">강좌 추가</h3>

<form id="form1">

<div class="mb-4">
<label class="form-label fw-semibold">강좌 제목</label>
<input type="text" id="title" name="title" class="form-control rounded-3">
</div>

<div class="mb-4">
<label class="form-label fw-semibold">강좌 상세</label>
<input type="text" id="description" name="description" class="form-control rounded-3">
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
<input type="date" id="start_day" name="start_day" class="form-control rounded-3">
</div>

<div class="col-md-6 mb-4">
<label class="form-label fw-semibold">강좌 종료일</label>
<input type="date" id="last_day" name="last_day" class="form-control rounded-3">
</div>
</div>

<div class="d-flex justify-content-end gap-2 mt-3">
<button type="button" class="btn btn-outline-secondary px-4"
        onclick="location.href='/management'">
취소
</button>

<button type="button" id="bt_regist"
        class="btn btn-primary px-4">
강좌 추가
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
function printCategory(title, list){
    let tag = "<option value=''>"+ title + "</option>";

    for(let i=0; i<list.length; i++){
        tag += "<option value='"+list[i].category_id+"'>"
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
	

	function registCourse(){
	    $.ajax({
	        url: "/management/registCourse",
	        type: "POST",
	        data: $("#form1").serialize(),   // ⭐ 여기 변경
	        success: function (result) {
	            if(result.success) {
	                alert(result.message);
	                location.href = "/management/successregist";
	            } else {
	                alert(result.message);
	            }
	        },
	        error: function () {
	            alert("서버 오류가 발생했습니다.");
	        }
	    });
	}
	
$("#bt_regist").click(function () {
                       registCourse();
        });

</script>