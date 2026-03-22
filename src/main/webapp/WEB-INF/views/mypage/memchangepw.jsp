<%@ page contentType="text/html; charset=UTF-8" %>

<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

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
    box-shadow: 0 8px 25px rgba(0,0,0,0.05);
}

.form-control {
    border-radius: 12px;
    padding: 10px 14px;
}

.form-control:focus {
    box-shadow: 0 0 0 0.2rem rgba(13,110,253,0.15);
}

.btn-pill {
    border-radius: 30px;
    padding: 8px 20px;
    font-weight: 600;
}
</style>

<!-- My Page Section -->
        <div class="page-header text-center">
    <div class="container">
        <h1>비밀번호 변경</h1>
        <p>현재 비밀번호 확인 후 새 비밀번호를 설정하세요</p>
    </div>
</div>

<div class="container pb-5">
    <div class="row">

        <div class="col-lg-3 mb-4">
            <%@ include file="/WEB-INF/views/main/inc/mypageSidebar.jsp" %>
        </div>

        <div class="col-lg-9">
            <div class="card card-custom p-5">

                <form id="pwForm" style="max-width:500px; margin:auto;">

                    <div class="mb-4">
                        <label class="form-label fw-bold">현재 비밀번호</label>
                        <div class="input-group">
                            <input type="password" id="currentPw" class="form-control">
                            <button type="button"
                                    id="checkCurrentPwBtn"
                                    class="btn btn-outline-primary btn-pill">
                                확인
                            </button>
                        </div>
                        <div id="pwCheckResult" class="small mt-2"></div>
                    </div>

                    <hr class="my-4">

                    <div class="mb-3">
                        <label class="form-label fw-bold">새 비밀번호</label>
                        <input type="password" id="newPw" class="form-control" disabled>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">새 비밀번호 확인</label>
                        <input type="password" id="newPwConfirm" class="form-control" disabled>
                        <div id="confirmMsg" class="small mt-2"></div>
                    </div>

                    <div class="d-grid">
                        <button type="button"
                                id="bt_change_pw"
                                class="btn btn-primary btn-pill"
                                disabled>
                            비밀번호 변경하기
                        </button>
                    </div>

                </form>

            </div>
        </div>

    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>

<script>
    let isVerified = false;

    // 1. 현재 비밀번호 확인 버튼 로직
    $("#checkCurrentPwBtn").click(function() {
        const currentPw = $("#currentPw").val();
        if(!currentPw) { alert("비밀번호를 입력하세요."); return; }

        $.ajax({
            url: "/member/checkCurrentPw",
            type: "POST",
            data: { currentPw },
            success: function(res) {
                if(res.status === "success") {
                	$("#pwCheckResult").text("인증 성공").addClass("text-success");
                    $("#newPw, #newPwConfirm").prop("disabled", false);
                    isVerified = true;
                    $("#currentPw").prop("readonly", true);
                } else {
                    alert(res.message);
                    isVerified = false;
                }
            }
        });
    });

    // 2. 실시간 비밀번호 일치 확인
    $("#newPw, #newPwConfirm").on("keyup", function() {
        const p1 = $("#newPw").val();
        const p2 = $("#newPwConfirm").val();
        
        if(p1 && p2) {
            if(p1 === p2) {
            	$("#confirmMsg").text("비밀번호가 일치합니다.").addClass("text-success");
                $("#bt_change_pw").prop("disabled", false);
            } else {
            	$("#confirmMsg").text("비밀번호가 일치하지 않습니다.").addClass("text-danger");
                $("#bt_change_pw").prop("disabled", true);
            }
        }
    });

    // 3. 최종 변경 버튼 실행
    $("#bt_change_pw").click(function() {
        if(!isVerified) return;
        
        $.ajax({
            url: "/member/password",
            type: "POST",
            data: { 
                currentPw: $("#currentPw").val(),
                newPw: $("#newPw").val() 
            },
            success: function(res) {
                alert(res.message);
                location.href = "/mypage";
            }
        });
    });
</script>