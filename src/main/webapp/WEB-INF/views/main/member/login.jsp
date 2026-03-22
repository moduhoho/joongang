<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zxx">

<head>
<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>
    
    
</head>

<body>
	
    <!-- Hero Section Begin -->
    <section class="login">
	    
		<div class="container">
		        <div class="row">
		            <div class="col-lg-12 p-5 mt-5 mb-5">
	 					<!-- 로그인/회원가입 폼 시작 -->
						<div class="auth-card p-5 bg-white mx-auto" style="max-width:420px;">
						                   <div class="text-center mb-4">
    <h2 class="fw-bold">로그인</h2>
</div>
                    
				     	     <!-- 아이디 / 비밀번호 로그인 -->
					         <form id="loginForm">
							    <div class="mb-2">
							        <input type="text" name="id" id="id" class="form-control" placeholder="아이디" required>
							    </div>
							    <div class="mb-3">
							        <input type="password" name="pw" id="pw" class="form-control" placeholder="비밀번호" required>
							    </div>
							
							    <button type="button" id="bt_login" class="btn btn-primary btn-pill w-100 py-2">
							        로그인
							    </button>
							</form>
	
				
					          <!-- 회원가입 -->
					          <div class="text-center mt-3">
						            <a href="/member/registform" class="text-decoration-none p-2">회원가입</a> |
						            <a href="/member/findidform" class="text-decoration-none p-2">아이디 찾기</a> | 
						            <a href="/member/findpwform" class="text-decoration-none p-2">비밀번호 찾기</a>
						      </div>
				
				        </div>	                
		                <!-- 로그인/회원가입 폼 끝 -->  	                
		            </div>
		        </div>
		</div>


    </section>
    <!-- Hero Section End -->

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>

<script>

		function login() {
		    $.ajax({
		        url: "/member/login",
		        type: "POST",
		        data: $("#loginForm").serialize(),
		        success: function(result) {
		            if (result.success) {
		            	 if (result.type === "ADMIN") {
	            			alert(result.message);
	            			location.href = "/";
            		        //location.href = "/futurehealth/admin/main";
            		    } else { //result.type === "MEMBER")
            				alert(result.message);
            		        location.href = "/";
            		    }
		            } else {
		                alert(result.message);
		            }
		        },
		        error: function(xhr) {
		            alert("로그인 중 오류가 발생했습니다.");
		        }
		    });
		}
		
		$(() => {
		    $("#bt_login").click(() => {
		        login();
		    });
		});
  
		function requestProviderUrl(provider){
			$.ajax({
				url:"/oauth2/authorize/"+provider,
				method:"GET",
				success:function(result, status, xhr){
					 console.log("서버로부터 받은 인증 요청 url은 ", result);
					 alert(result);
					 location.href=result;
				}				
			});			
		}
		
		$(()=>{
			
			$(".btn-google").click(()=>{
				requestProviderUrl("google");
			});
			
			$(".btn-naver").click(()=>{
				requestProviderUrl("naver");
			});
			
			$(".btn-kakao").click(()=>{
				requestProviderUrl("kakao");
			});
			
		});
	</script>
	
</body>
</html>