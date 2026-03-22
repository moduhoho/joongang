<%@ page contentType="text/html; charset=UTF-8" %>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>


<!-- My Page Section -->
<div class="container py-5">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-lg-3">
            <%@ include file="/WEB-INF/views/main/inc/mypageSidebar.jsp" %>
        </div>

        <!-- Content -->
<div class="col-lg-9">
    <div class="bg-white p-5 rounded shadow-sm text-center">

        <div class="mb-4">
            <div class="display-4 text-success mb-3">
                <i class="fa fa-check-circle"></i>
            </div>
            <h2 class="fw-bold">회원 정보 수정 완료</h2>
        </div>

        <div class="alert alert-success">
            정보가 성공적으로 수정되었습니다.
        </div>

        <a href="/mypage"
           class="btn btn-primary px-4 py-2 fw-bold mt-3">
            마이페이지로 돌아가기
        </a>

    </div>
</div>

    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>