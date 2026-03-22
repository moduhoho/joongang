<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.ch.edukate.dto.Enrollment" %>
<%@ page import="java.util.List" %>
<%@ page language="java" pageEncoding="UTF-8"%>

<%
    List<Enrollment> enrollList = (List<Enrollment>)request.getAttribute("enrollList");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<style>
.page-header {
    background: #ffffff;
    padding: 50px 0;
    border-bottom: 1px solid #f1f3f5;
    margin-bottom: 40px;
}

.page-header h1 {
    font-weight: 700;
}

.page-header p {
    color: #6c757d;
    margin-bottom: 0;
}

.card-custom {
    border: none;
    border-radius: 16px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.05);
}

.table thead {
    background-color: #f8f9fa;
}

.table th {
    font-weight: 600;
}

.btn-primary-custom {
    background-color: #0d6efd;
    border: none;
    border-radius: 30px;
    padding: 6px 18px;
    font-size: 0.85rem;
}

.btn-primary-custom:hover {
    opacity: 0.9;
}

.btn-cancel {
    border-radius: 30px;
    padding: 6px 18px;
    font-size: 0.85rem;
}
</style>

<!-- Page Header -->
<div class="page-header text-center">
    <div class="container">
        <h1>내 강의실</h1>
        <p>수강 중인 강의를 확인하고 학습을 이어가세요</p>
    </div>
</div>

<!-- My Page Section -->
<div class="container pb-5">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-lg-3 mb-4">
            <%@ include file="/WEB-INF/views/main/inc/mypageSidebar.jsp" %>
        </div>

        <!-- Content -->
        <div class="col-lg-9">
            <div class="card card-custom">
                <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center">
                    <h4 class="mb-0 font-weight-bold">수강 목록</h4>
                </div>

                <div class="card-body p-0">
                    <form id="courseForm" method="post">
                        <div class="table-responsive">
                            <table class="table table-hover mb-0">
                                <thead>
                                <tr>
                                    <th>강좌명</th>
                                    <th>카테고리</th>
                                    <th>강사</th>
                                    <th>시작일</th>
                                    <th>종료일</th>
                                    <th class="text-center">관리</th>
                                </tr>
                                </thead>
                                <tbody>
                                <%
                                    if(enrollList != null && !enrollList.isEmpty()){
                                        for(Enrollment enroll : enrollList){
                                %>
                                <tr>
                                    <td><%=enroll.getCourse().getTitle() %></td>
                                    <td><%=enroll.getCourse().getCategory() != null ? enroll.getCourse().getCategory().getCategory_name() : "" %></td>
                                    <td><%=enroll.getCourse().getMember() != null ? enroll.getCourse().getMember().getName() : "" %></td>
                                    <td><%=enroll.getCourse().getStart_day()%></td>
                                    <td><%=enroll.getCourse().getLast_day()%></td>
                                    <td class="text-center">
                                        <a href="/watch/coursehome?course_id=<%=enroll.getCourse().getCourse_id()%>"
											   class="btn btn-primary btn-primary-custom study-btn"
											   data-start-day="<%=enroll.getCourse().getStart_day()%>">
											   학습하기
											</a>
                                        <button type="button"
                                                class="btn btn-outline-danger btn-cancel cancel-btn"
                                                data-enroll-id="<%=enroll.getEnroll_id()%>">
                                            수강취소
                                        </button>                                
                                    </td>
                                </tr>
                                <%
                                        }
                                    }else{
                                %>
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-muted">
                                        등록된 강의가 없습니다.
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                                </tbody>
                            </table>
                        </div>
                    </form>
                </div>
            </div>
        </div>

    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>
<script>
$(".study-btn").click(function(e){

    const startDay = $(this).data("start-day"); // 강좌 시작일
    const today = new Date().toISOString().slice(0,10); // 오늘 날짜 YYYY-MM-DD

    if(startDay > today){
        alert("아직 강좌 시작일이 지나지 않았습니다.");
        e.preventDefault(); // 페이지 이동 막기
    }

});

$(document).ready(function(){

    $(".cancel-btn").click(function(){

        let enroll_id = $(this).data("enroll-id");

        if(confirm("정말 신청 취소하시겠습니까?")){

            $.ajax({
                url: "/mypage/deleteEnroll",
                type: "post",
                data: {
                    enroll_id: enroll_id
                },
                success: function(response){
                    alert("수강신청이 취소되었습니다.");
                    location.reload(); // 새로고침
                },
                error: function(){
                    alert("삭제 중 오류가 발생했습니다.");
                }
            });

        }

    });

});
</script>