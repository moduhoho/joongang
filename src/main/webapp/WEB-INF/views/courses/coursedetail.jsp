<%@ page import="com.ch.edukate.dto.Course" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
Course course = (Course)request.getAttribute("courseByCourseId");
%>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<section style="min-height: 90vh; background:#f8f9fa;">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">

                <div class="card border-0 rounded-4">
                    <div class="card-body p-5">

                        <h3 class="fw-bold mb-4 text-center">
                            <%= course.getTitle() %>
                        </h3>

                        <hr>

                        <p><strong>📂 카테고리 :</strong>
                            <%= course.getCategory().getCategory_name() %>
                        </p>

                        <p><strong>📅 강좌 운영 기간 :</strong>
                            <%= course.getStart_day() %>
                            ~
                            <%= course.getLast_day() %>
                        </p>

                        <p><strong>👨‍🏫 강사 :</strong>
                            <%= course.getMember().getName() %>
                        </p>


                        <p class="mt-4">
                            <strong>📖 강좌 설명</strong><br>
                            <%= course.getDescription() %>
                        </p>
     
                        <div class="text-center mt-5">
                            <a href="/courses"
                               class="btn btn-outline-secondary rounded-pill px-4">
                               목록으로
                            </a>
						<% if (member == null || !"teacher".equals(member.getRole())) { %>
                            <button type="button"
                                    onclick="enrollCourse(<%=course.getCourse_id()%>)"
                                    class="btn btn-primary rounded-pill px-4">
                                수강 신청
                            </button>
                            <% } %>
                        </div>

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
function enrollCourse(courseId) {
    $.ajax({
        url: '/enroll/course',
        type: 'POST',
        data: { course_id: courseId },
        success: function(res) {
            // res는 컨트롤러가 리턴한 Map (success, message 등)
            if (res.success) {
                // 1. 성공 시 (신규 수강신청 성공)
                alert(res.message);
                location.href = "/mypage";
            } else {
                // 2. 실패 상황들
                if (res.message === "로그인 상태가 아닙니다.") {
                	alert(res.message);
                    location.href = "/member/loginform"; // 로그인 페이지로 리디렉션               	
                    
                } else if (res.message === "이미 해당 강의를 수강신청 하셨습니다.") {
                    // 3. 로그인 안 된 상태일 경우
                    alert(res.message);
                    location.href = "/mypage"; // 이미 신청했어도 마이페이지로
                } else {
                    // 4. 진짜 수강신청 실패 시
                    alert(res.message);
                    location.href = "/courses";
                }
            }
        },
        error: function() {
            alert("서버 통신 오류가 발생했습니다.");
            location.href = "/courses";
        }
    });
}
</script>