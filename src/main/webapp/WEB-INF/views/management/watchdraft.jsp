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


<div class="col-12">
    <div class="card border-0 shadow-sm p-4">
<% if (lectureList == null || lectureList.isEmpty()) { %>
            <div class="text-center py-5">
                <p class="text-muted fw-bold fs-5">등록된 차시가 없습니다.</p>
                <button type="button" class="btn btn-outline-primary px-4 py-2"
                        onclick="location.href='/watch/coursehome?course_id=<%= course.getCourse_id() %>'">
                    <i class="bi bi-arrow-left me-2"></i>내 강좌 관리로 돌아가기
                </button>
            </div>
        <% } else { %>
            <%-- 기존 select, iframe, 설명, 수강완료 버튼 전부 여기 --%>
            <div class="mb-4">
                
            
            <div class="select-wrapper">
            <label for="lectureSelect" class="form-label fw-bold">강의 차시 선택</label>
<select class="form-select custom-select-lg" id="lectureSelect">
			    <% for(Lecture lec : lectureList) { %>
			        <option value="<%= lec.getLecture_id() %>" 
			            <%= (lec.getLecture_id() == lecture.getLecture_id()) ? "selected" : "" %>>
			            <%= lec.getLecture_order() %>차시 : <%= lec.getTitle() %>
			        </option>
			    <% } %>
			</select>
        </div>
         </div>

       <div class="mx-auto" style="position: relative; width: 80vw; height: 60vh;">
		    <iframe id="youtubeVideo" 
		            src="${embedUrl}" 
		            title="YouTube video player" 
		            frameborder="0" 
		            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" 
		            allowfullscreen 
		            style="width: 100%; height: 100%;"></iframe>
		</div>

        <div class="lecture-description mb-5" style="margin-top: 30px;">
		    <h4 class="fw-bold mb-3 text-primary">강의 상세 설명</h4>
		    <div id="Description" class="p-4 bg-light rounded border">
		        <p id="lectureDescription" class="mb-0 text-muted" style="line-height: 1.8; white-space: pre-line;">
		            <%= lecture != null ? lecture.getPortfolio_summary() : "" %>
		        </p>
		    </div>
		</div>

        <div class="d-flex justify-content-between align-items-center pt-3 border-top">
            <button type="button" class="btn btn-outline-secondary px-4 py-2" onclick="location.href='/watch/coursehome?course_id=<%=course.getCourse_id()%>'">
                <i class="bi bi-x-lg me-2"></i>그만 보기
            </button>
        </div>
            </div>
        <% } %>
      
    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>


<script>
const lectureList = <%= lectureList != null ? new com.fasterxml.jackson.databind.ObjectMapper().writeValueAsString(lectureList) : "[]" %>;

document.addEventListener('DOMContentLoaded', function() {
 const lectureSelect = document.getElementById('lectureSelect');
 const youtubeVideo = document.getElementById('youtubeVideo');
 const lectureDescription = document.getElementById('lectureDescription');

 // YouTube URL에서 ID 추출 함수
 function getYoutubeId(url) {
     if (!url) return null;
     const regExp = /^.*(youtu.be\/|v\/|u\/\w\/|embed\/|watch\?v=|\&v=)([^#\&\?]*).*/;
     const match = url.match(regExp);
     return (match && match[2].length === 11) ? match[2] : null;
 }

 // 선택 박스 변경 이벤트
 lectureSelect.addEventListener('change', function() {
     const selectedId = parseInt(this.value);
     const selectedLecture = lectureList.find(l => l.lecture_id === selectedId);
     
     if (selectedLecture) {
         // 영상 교체
         if (selectedLecture.video_url) {
             const videoId = getYoutubeId(selectedLecture.video_url);
             if (videoId) {
                 youtubeVideo.src = "https://www.youtube.com/embed/" + videoId;
             }
         }
         // 설명 교체
         lectureDescription.textContent = selectedLecture.portfolio_summary || "설명이 없습니다.";
         
         // [추가 팁] 수강 완료 버튼의 onclick ID도 변경해줘야 합니다.
         const attendBtn = document.querySelector('button[onclick^="getAttendance"]');
         if(attendBtn) {
             attendBtn.setAttribute("onclick", `getAttendance(${selectedId})`);
         }
     }
 });
});
</script>