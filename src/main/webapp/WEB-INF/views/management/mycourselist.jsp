<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.ch.edukate.dto.Course" %>
<%@ page import="java.util.List" %>
<%@ page language="java" pageEncoding="UTF-8"%>

<%
    List<Course> courseList = (List<Course>)request.getAttribute("courseList");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<section style="min-height: 90vh; background:#f4f6f9;">
<div class="container py-5">
    <div class="row">

        <div class="col-lg-3 mb-4">
            <%@ include file="/WEB-INF/views/main/inc/manageMainSidebar.jsp" %>
        </div>

        <div class="col-lg-9">
            <div class="card border-0 shadow-sm rounded-4">
                <div class="card-header bg-white border-0 d-flex justify-content-between align-items-center py-3">
                    <h4 class="fw-bold mb-0"> 📚 강좌 목록</h4>
                    <a href="/management/courseregistform" class="btn btn-primary rounded-pill px-4">
                        + 강좌 추가
                    </a>
                </div>

                <div class="card-body p-0">
                    <form id="courseForm" method="post" action="/management/deleteAllCourse">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0">
                                <thead class="table-light">
                                <tr>
                                    <th style="width:50px;"><input type="checkbox" id="checkAll"></th>
                                    <th>제목</th>
                                    <th>카테고리</th>
                                    <th>강사</th>
                                    <th>시작일</th>
                                    <th>종료일</th>
                                    <th style="width:220px;">관리</th>
                                </tr>
                                </thead>
                                <tbody>
                                <%
                                    if(courseList != null){
                                        for(Course course : courseList){
                                %>
                                <tr>
                                    <td>
                                        <input type="checkbox" name="course_ids" value="<%=course.getCourse_id()%>">
                                    </td>
                                    <td class="fw-semibold"><%=course.getTitle()%></td>
                                    <td><%=course.getCategory()!=null?course.getCategory().getCategory_name():""%></td>
                                    <td><%=course.getMember()!=null?course.getMember().getName():""%></td>
                                    <td><%=course.getStart_day()%></td>
                                    <td><%=course.getLast_day()%></td>
                                    <td>
                                        <a href="/watch/coursehome?course_id=<%=course.getCourse_id()%>" 
                                           class="btn btn-outline-info btn-sm rounded-pill px-3">
                                            강좌 홈
                                        </a>
                                        <a href="/management/courseeditform?course_id=<%=course.getCourse_id()%>" 
                                           class="btn btn-outline-warning btn-sm rounded-pill px-3">
                                            수정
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

                        <div class="card-footer bg-white border-0 text-end py-3">
                            <button type="button" id="bt_selectDelete" 
                                    class="btn btn-danger rounded-pill px-4">
                                선택 강좌 삭제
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
document.getElementById("checkAll").addEventListener("click", function(){
    const checked = this.checked;
    document.querySelectorAll("input[name='course_ids']").forEach(cb => cb.checked = checked);
});

function deleteSelectedCourses(){
    $.ajax({
        url: "/management/deleteAllCourse",
        type: "POST",
        data: $("#courseForm").serialize(),
        success: function (result) {
            if(result.success) {
                alert(result.message);
                location.href = "/management";
            } else {
                alert(result.message);
            }
        },
        error: function () {
            alert("서버 오류가 발생했습니다.");
        }
    });
}

$(() => {
    $("#bt_selectDelete").click(() => {

        // ✅ 체크된 항목 개수 확인
        const checkedCount = $("input[name='course_ids']:checked").length;

        if (checkedCount === 0) {
            alert("선택된 목록이 없습니다.");
            return; // 여기서 종료
        }

        if (confirm("정말로 course 정보를 삭제하시겠습니까?")) {
            deleteSelectedCourses();
        }
    });
});
</script>
