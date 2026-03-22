<%@page import="com.ch.edukate.dto.Course"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% Course course=(Course)request.getAttribute("courseByCourseId"); %>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<section style="min-height: 90vh; background-color: #f8f9fa;">
    <div class="container py-5">
        <div class="row">
            <div class="col-lg-3">
                <%@ include file="/WEB-INF/views/main/inc/courseDetailSidebar.jsp" %>
            </div>

            <div class="col-lg-9">
                <div class="card border-0 shadow-sm rounded-4 p-5 bg-white"> <h3 class="fw-bold mb-4 border-bottom pb-3"><%= course.getTitle() %></h3>

                    <div class="row g-2"> <div class="col-md-6">
                            <div class="p-3 border-bottom"> <small class="text-muted d-block">강좌 카테고리</small>
                                <span class="fw-bold fs-5"><%= course.getCategory().getCategory_name() %></span>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="p-3 border-bottom">
                                <small class="text-muted d-block">강사명</small>
                                <span class="fw-bold fs-5"><%= course.getMember().getName() %></span>
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="p-3 rounded-3 mt-2">
                                <div class="row">
                                    <div class="col-6 border-end">
                                        <small class="text-muted d-block">시작일</small>
                                        <span class="fw-semibold"><%= course.getStart_day() %></span>
                                    </div>
                                    <div class="col-6">
                                        <small class="text-muted d-block">종료일</small>
                                        <span class="fw-semibold"><%= course.getLast_day() %></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="mt-5">
                        <h5 class="fw-bold mb-3">강좌 상세 설명</h5>
                        <p class="text-muted" style="line-height: 1.8;">
                            <%= course.getDescription() %>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>