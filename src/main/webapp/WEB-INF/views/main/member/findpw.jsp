<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

    
    
    <!-- Hero Section Begin -->
    <section class="login">
	    
		<div class="container">
		        <div class="row">
		            <div class="col-lg-12 p-5 mt-5 mb-5">
	 					<!-- 로그인/회원가입 폼 시작 -->
						<div class="auth-card p-5 bg-white mx-auto" style="max-width:420px;">
						<div class="text-center mb-4">
    <h2 class="fw-bold">비밀번호 찾기</h2>
</div>

				     	     <!-- 아이디 / 비밀번호 로그인 -->
					         <form id="loginForm">
							    <div class="mb-3">
							        <input type="text" name="id" id="id" 
							               class="form-control" placeholder="아이디" required>
							    </div>
							
							    <div class="mb-3">
							        <input type="text" name="name" id="name" 
							               class="form-control" placeholder="이름" required>
							    </div>
							
							    <div class="mb-3">
							        <input type="text" name="email" id="email" 
							               class="form-control" placeholder="이메일" required>
							    </div>
							
							    <button type="button" id="bt_login"
							            class="btn btn-primary w-100 mb-3">
							        비밀번호 찾기
							    </button>
							</form>

	
							<div id="findPwResult" class="text-center mt-3"></div>
							
							<div class="text-center mt-3">
						            <a href="/member/registform" class="text-decoration-none p-2">회원가입</a> |
						            <a href="/member/loginform" class="text-decoration-none p-2">로그인</a> | 
						            <a href="/member/findidform" class="text-decoration-none p-2">아이디 찾기</a>
						      </div>
				
				        </div>	                
		                  	                
		            </div>
		        </div>
		</div>


    </section>
    <!-- Hero Section End -->

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>

<script>
function findPw() {
    $.ajax({
        url: "/member/findPw",
        type: "POST",
        data: $("#loginForm").serialize(), // id, name, email 전송
        success: function (result) {
            if (result.success) {
                $("#findPwResult")
                .html(result.message)
                    .css("color", "green");
                   // .text("회원님의 비밀번호는 " + result.pw + " 입니다.")
                   // .css("color", "green");
            } else {
                $("#findPwResult")
                    .text(result.message)
                    .css("color", "red");
            }
        },
        error: function () {
            alert("비밀번호 찾기 중 오류가 발생했습니다.");
        }
    });
}

$(() => {
    $("#bt_login").click(() => {
        findPw();
    });
});


</script>