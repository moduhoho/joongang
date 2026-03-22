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

<style>
.video-container {
    position: relative;
    width: 100%;
    padding-bottom: 56.25%; /* 16:9 Aspect Ratio */
    height: 0;
    overflow: hidden;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
}
.video-container iframe {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
}
/* 선택박스 높이 및 폰트 최적화 */
.custom-select-lg {
    border-radius: 10px;
    padding: 8px 15px; /* 패딩 축소 */
    font-size: 0.95rem; /* 글씨 크기 축소 */
    height: auto; /* 높이 자동 조절 */
    border: 2px solid #e9ecef;
    box-shadow: 0 2px 5px rgba(0,0,0,0.03);
}
/* 간격 조절 */
.lecture-description h5 {
    margin-bottom: 0.5rem !important; /* 제목 아래 간격 축소 */
}
.lecture-content {
    padding-top: 0 !important; /* 텍스트 상단 간격 제거 */
    margin-top: 0 !important;
}
/* 버튼 통일성 */
.bottom-btn {
    padding: 10px 25px;
    font-weight: 600;
    border-radius: 50px;
    display: flex;
    align-items: center;
    justify-content: center;
    height: 48px;
}
</style>

<div class="container py-5">
    <div class="col-12">
        <div class="card border-0 shadow-sm p-lg-5 p-4 rounded-4">
            <% if (lectureList == null || lectureList.isEmpty()) { %>
                <div class="text-center py-5">
                    <p class="text-muted fw-bold fs-5">등록된 차시가 없습니다.</p>
                    <button class="btn btn-primary rounded-pill" onclick="history.back()">돌아가기</button>
                </div>
            <% } else { %>
                <div class="mb-4">
                    <label for="lectureSelect" class="form-label fw-bold text-secondary small">학습 중인 강의 차시</label>
                    <select class="form-select custom-select-lg" id="lectureSelect" onchange="location.href='/watch/watchlecture?lecture_id='+this.value">
                        <% for(Lecture lec : lectureList) { %>
                            <option value="<%= lec.getLecture_id() %>" <%= (lec.getLecture_id() == lecture.getLecture_id()) ? "selected" : "" %>>
                                [<%= lec.getLecture_order() %>차시] <%= lec.getTitle() %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="video-container mb-4">
                    <iframe id="youtubeVideo" src="${embedUrl}" frameborder="0" allowfullscreen></iframe>
                </div>

                <div class="lecture-description mb-5">
                    <h5 class="fw-bold"><i class="bi bi-info-circle me-2 text-primary"></i>강의 상세 설명</h5>
                    <div class="lecture-content">
                        <p class="mb-0 text-dark" style="line-height: 1.6; white-space: pre-line; font-size: 0.95rem;">
                            <%= lecture != null ? lecture.getPortfolio_summary() : "설명이 없습니다." %>
                        </p>
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center pt-4 border-top">
                    <button type="button" class="btn btn-outline-secondary bottom-btn" onclick="location.href='/watch/lecturelist?course_id=<%=course.getCourse_id()%>'">
                        <i class="bi bi-list-ul me-2"></i>목록으로
                    </button>
                    
                    <% 
                        Boolean isExpired = (Boolean)request.getAttribute("isExpired");
                        if (isExpired != null && !isExpired) { 
                    %>
                        <button type="button" onclick="getAttendance(<%= lecture.getLecture_id() %>)" class="btn btn-primary bottom-btn">
                            수강 완료 <i class="bi bi-check-lg ms-2"></i>
                        </button>
                    <% } else { %>
                        <span class="badge bg-danger p-3 rounded-pill">수강 기간 종료</span>
                    <% } %>
                </div>
            <% } %>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>

<script>
function changeLecture(lectureId) {
    const courseId = "<%= course.getCourse_id() %>";
    // 주소창의 URL을 변경하여 페이지를 새로고침합니다.
    location.href = "/watch/watchlecture?course_id=" + courseId + "&lecture_id=" + lectureId;
}


function getAttendance(lectureId) {
 $.ajax({
     url: '/watch/addattendance',
     type: 'POST',
     data: { lecture_id: lectureId },
     success: function(res) {
         // res는 컨트롤러가 리턴한 Map (success, message 등)
         if (res.success) {
             alert(res.message);
         } else if (res.message === "이미 해당 강의를 시청하셨습니다.") {
                 alert(res.message);
         }
             else {
             alert(res.message);
         }           
     },
     error: function() {
         alert("서버 통신 오류가 발생했습니다.");
     }
 });
}
</script>