<%@page import="com.ch.edukate.dto.Course"%>
<%@page import="com.ch.edukate.dto.Lecture"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<%
    List<Course> courseList = (List<Course>) request.getAttribute("courseList");
    Map<Integer, List<Lecture>> attendedLectureMap = 
        (Map<Integer, List<Lecture>>) request.getAttribute("attendedLectureMap");
    Map<Integer, Integer> attendanceRateMap =
            (Map<Integer, Integer>) request.getAttribute("attendanceRateMap");
    Map<Integer, Integer> attendedCountMap =
    	    (Map<Integer, Integer>) request.getAttribute("attendedCountMap");
    	Map<Integer, Integer> totalLectureCountMap =
    	    (Map<Integer, Integer>) request.getAttribute("totalLectureCountMap");
%>

<style>
.page-header {
    background: #ffffff;
    padding: 50px 0;
    border-bottom: 1px solid #f1f3f5;
    margin-bottom: 40px;
}

.card-custom {
    border: none;
    border-radius: 16px;
}

.progress {
    border-radius: 12px;
    overflow: hidden;
}

.course-lecture-card {
    border: none;
    border-radius: 14px;
}

.custom-select-box {
    max-width: 500px;
    margin: 0 auto;
    border-radius: 10px;
    border: 2px solid #e9ecef;
    padding: 10px 15px;
    font-weight: 500;
    cursor: pointer;
}
.custom-select-box:focus {
    border-color: #0d6efd;
    box-shadow: none;
}
</style>

<section style="min-height: 90vh; background-color: #f8f9fa;">
    <div class="container py-5">
        <div class="row justify-content-center">
        <div class="col-lg-3">
            <%@ include file="/WEB-INF/views/main/inc/mypageSidebar.jsp" %>
        </div>
        
            <div class="col-lg-9">
                <div class="card card-custom p-5">
                    <h2 class="fw-bold text-center mb-4">나의 포트폴리오</h2>
					 <p class="text-center">강의 수강 기록과 출석 현황을 확인하세요</p>
                    <% if (courseList == null || courseList.isEmpty()) { %>
                        <p class="text-muted text-center">수강신청한 강좌가 없습니다.</p>
                    <% } else { %>
                    <div class="text-center mb-5">
                    <label class="form-label fw-bold mb-2">수강 중인 강좌 선택</label>
                    <select class="form-select custom-select-box mx-auto" id="courseSelect" onchange="changeCourse()">
                        <% for (Course course : courseList) { %>
                            <option value="<%= course.getCourse_id() %>"><%= course.getTitle() %></option>
                        <% } %>
                    </select>
                </div>				
						

                        <!-- Course별 출석 Lecture 목록 -->
                        <% for (Course course : courseList) {
    List<Lecture> lectures = attendedLectureMap.get(course.getCourse_id());
    int rate = attendanceRateMap != null && attendanceRateMap.get(course.getCourse_id()) != null
            ? attendanceRateMap.get(course.getCourse_id()) : 0;
    int attended = attendedCountMap != null && attendedCountMap.get(course.getCourse_id()) != null
            ? attendedCountMap.get(course.getCourse_id()) : 0;
    int total = totalLectureCountMap != null && totalLectureCountMap.get(course.getCourse_id()) != null
            ? totalLectureCountMap.get(course.getCourse_id()) : 0;
    String barColor = rate >= 80 ? "bg-success" : rate >= 50 ? "bg-warning" : "bg-danger";
%>

<!-- 🔹 course별 영역 -->
<div class="course-box-area" data-course="<%= course.getCourse_id() %>" style="display:none;">


 <div class="mb-4">
     <div class="d-flex justify-content-between mb-1">
         <span class="fw-bold">전체 출석률</span>
         <span class="fw-bold"><%= attended %> / <%= total %> (<%= rate %>%)</span>
     </div>
     <div class="progress" style="height: 24px;">
         <div class="progress-bar <%= barColor %> fw-bold"
              role="progressbar"
              style="width: <%= rate %>%;"
              aria-valuenow="<%= rate %>"
              aria-valuemin="0"
              aria-valuemax="100">
             <%= rate %>%
         </div>
     </div>
 </div>

        <!-- 출석 강의 목록 -->
        <% if (lectures == null || lectures.isEmpty()) { %>
            <p class="text-muted">출석한 강의 차시가 없습니다.</p>
        <% } else { %>
            <% for (Lecture lecture : lectures) { %>
                <div class="card course-lecture-card mb-3">
                    <div class="card-body">
                        <h6 class="fw-bold"><%= lecture.getLecture_order() %>차시: <%= lecture.getTitle() %></h6>
                        <p class="text-muted mb-0" style="white-space: pre-line;">
                            <%= lecture.getPortfolio_summary() %>
                        </p>
                    </div>
                </div>
            <% } %>
        <% } %>
    </div>
 <% } %>
</div> <!-- course-box-area 끝 -->
                  <%  }%>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>


<script>
function changeCourse() {
    const selected = document.getElementById('courseSelect').value;
    const sections = document.querySelectorAll('.course-box-area');

    sections.forEach(section => {
        const courseId = section.getAttribute('data-course');

        if (courseId === selected) {
            section.style.display = 'block';
        } else {
            section.style.display = 'none';
        }
    });
}

// 🔹 페이지 로드시 첫 강의 자동 표시
document.addEventListener("DOMContentLoaded", function() {
    changeCourse();
});
</script>