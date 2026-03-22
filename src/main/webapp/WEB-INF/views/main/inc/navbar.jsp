<%@page import="com.ch.edukate.dto.Member"%>
<%
    String currentMenu = (String) request.getAttribute("currentMenu");
	Member member = (Member) session.getAttribute("member");
%>
<%@ page contentType="text/html; charset=UTF-8" %>
<div class="container-fluid p-0">
    <nav class="navbar navbar-expand-lg bg-white navbar-light py-3 py-lg-0 px-lg-5">
        <a href="/" class="navbar-brand ml-lg-3">
            <h1 class="m-0 text-uppercase text-primary">
                <i class="fa fa-book-reader mr-3"></i>Edukate
            </h1>
        </a>

        <button type="button" class="navbar-toggler" data-toggle="collapse" data-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-between px-lg-3" id="navbarCollapse">
            <div class="navbar-nav mx-auto py-0">
			    <a href="/"
			       class="nav-item nav-link <%= "home".equals(currentMenu) ? "active" : "" %>">
			        홈
			    </a>
			
			    <a href="/courses"
			       class="nav-item nav-link <%= "courses".equals(currentMenu) ? "active" : "" %>">
			        전체 강좌 목록
			    </a>
			
			<% if (member != null && "student".equals(member.getRole())) { %>
			       
			      <a href="/mypage"
			       class="nav-item nav-link <%= "mypage".equals(currentMenu) ? "active" : "" %>">
			        마이페이지(내강의실)
			    </a>
			    <% } else if (member != null && "teacher".equals(member.getRole())) { %>
			        <a href="/management"
			       class="nav-item nav-link <%= "mypage".equals(currentMenu) ? "active" : "" %>">
			        내 강좌 목록
			    </a>
			        

			    <% } %>   
			</div>

			<div class="d-flex align-items-center mt-3 mt-lg-0">
			    <% if (member == null) { %>
			        <a href="/member/registform" class="btn btn-primary py-2 px-4 me-2">회원가입</a>
			        <a href="/member/loginform" class="btn btn-outline-primary py-2 px-4">로그인</a>
			    <% } else if ("student".equals(member.getRole())) { %>
					<span class="me-3"><%= member.getName() %>님 반갑습니다.</span>					
					<div style="display: inline-block; width: 20px;"></div>
					<a href="/member/logout" class="btn btn-outline-primary py-2 px-4">로그아웃</a>
			    <% } else if ("teacher".equals(member.getRole())) { %>
			        <span class="me-2"><%= member.getName() %>님 반갑습니다.</span>
			        
			        <div style="display: inline-block; width: 20px;"></div>
			        <a href="/member/logout" class="btn btn-outline-primary py-2 px-4">로그아웃</a>
			    <% } %>
			</div>

<!--&nbsp;&nbsp;&nbsp;&nbsp; 넣으면 빈칸을 만들 수 있다. -->

            </div>
        </div>
    </nav>
</div>