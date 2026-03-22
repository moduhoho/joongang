<%@page import="java.util.Set"%>
<%@page import="com.ch.edukate.dto.Course"%>
<%@page import="com.ch.edukate.dto.Lecture"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Course course = (Course)request.getAttribute("courseByCourseId");
List<Lecture> lectureList = (List<Lecture>) request.getAttribute("lectureList");

Map<Integer, Set<Integer>> attendedLectureMap =
(Map<Integer, Set<Integer>>)request.getAttribute("attendedLectureMap");

Set<Integer> attendedLectureIds =
attendedLectureMap.get(course.getCourse_id());
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<style>
.table thead {
    background-color: #f8f9fa;
}

.lecture-row { transition: 0.2s; }
    .lecture-row:hover { background-color: #f8f9ff; }
    /* 수강 여부 배지 스타일 통일 */
    .status-badge {
        display: inline-block;
        padding: 6px 16px;
        border-radius: 50px;
        font-size: 0.85rem;
        font-weight: 600;
        text-align: center;
        min-width: 90px;
    }
    .badge-completed { background-color: #e6fcf5; color: #0ca678; border: 1px solid #0ca678; }
    .badge-pending { background-color: #f8f9fa; color: #adb5bd; border: 1px solid #dee2e6; }
</style>

<section style="min-height: 90vh; background-color: #f8f9fa;">
<div class="container py-5">
<div class="row">

    <!-- Sidebar -->
    <div class="col-lg-3">
        <%@ include file="/WEB-INF/views/main/inc/courseDetailSidebar.jsp" %>
    </div>

    <!-- Main Content -->
    <div class="col-lg-9">

        <div class="card border-0 shadow-sm rounded-4">

            <% if (lectureList == null || lectureList.isEmpty()) { %>

                <div class="text-center py-5">
                    <p class="text-muted fw-bold fs-5">
                        해당 강의에 등록된 차시가 없습니다.
                    </p>

                    <button type="button"
                            class="btn btn-outline-primary rounded-pill px-4"
                            onclick="location.href='/watch/coursehome?course_id=<%= course.getCourse_id() %>'">
                        강의 홈으로 돌아가기
                    </button>
                </div>

            <% } else { %>

                <div class="card-header bg-white border-0 pt-4 px-4">
                    <h4 class="fw-bold mb-0">
                        <%= course.getTitle() %> 강의 목록
                    </h4>
                </div>

                <div class="card-body p-0">

                    <table class="table align-middle">
    <thead class="table-light">
        <tr>
            <th class="ps-4">차시</th>
            <th>강의 제목</th>
            <th class="text-center">상태</th>
            <th class="text-end pe-4">학습하기</th>
        </tr>
    </thead>
    <tbody>
        <% for(Lecture lecture : lectureList){ %>
        <tr class="lecture-row">
            <td class="ps-4 fw-bold text-secondary"><%=lecture.getLecture_order()%>차</td>
            <td><%=lecture.getTitle()%></td>
            <td class="text-center">
                <% if(attendedLectureIds != null && attendedLectureIds.contains(lecture.getLecture_id())){ %>
                    <span class="status-badge badge-completed">수강완료</span>
                <% } else { %>
                    <span class="status-badge badge-pending">미완료</span>
                <% } %>
            </td>
            <td class="text-end pe-4">
                <a href="/watch/watchlecture?lecture_id=<%=lecture.getLecture_id()%>"
                   class="btn btn-sm btn-outline-primary rounded-pill px-3">
                    강의 보기 <i class="bi bi-play-fill"></i>
                </a>
            </td>
        </tr>
        <% } %>
    </tbody>
</table>

                </div>

            <% } %>

        </div>

    </div>
</div>
</div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>