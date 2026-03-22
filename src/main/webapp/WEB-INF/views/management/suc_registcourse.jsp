<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<section style="min-height:70vh; display:flex; align-items:center; justify-content:center; background:#f4f6f9;">
<div class="card shadow-sm border-0 rounded-4 text-center p-5" style="max-width:500px;">

<h3 class="fw-bold mb-3">강좌 추가 완료 🎉</h3>
<p class="text-muted mb-4">새로운 강의가 성공적으로 등록되었습니다.</p>

<a href="/management" class="btn btn-primary rounded-pill px-4">
내 강의 관리로 돌아가기
</a>

</div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>