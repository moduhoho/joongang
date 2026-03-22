<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>
<style>
.auth-card {
    border: none;
    border-radius: 18px;
}
.form-control {
    border-radius: 12px;
    padding: 10px 14px;
}
.btn-pill {
    border-radius: 30px;
    font-weight: 600;
}
</style>

<section class="memregist" style="min-height: 90vh; background-color: #f8f9fa;">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">

                <div class="auth-card p-5 bg-white">

                    <div class="text-center mb-4">
                        <h2 class="fw-bold">회원가입</h2>
                        <p class="text-muted">회원가입을 위해 아래 내용을 작성해주세요.</p>
                        <p class="text-danger small">* 표시는 필수 입력 사항입니다.</p>
                    </div>

                    <form id="form1">
                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                아이디 <span class="text-danger">*</span>
                            </label>
                            <div class="input-group">
                                <input type="text" id="id" name="id" class="form-control" placeholder="Enter Your ID" required>
                                <button type="button" id="checkId" class="btn btn-outline-primary">
                                    중복확인
                                </button>
                            </div>
                            <div id="idCheckResult" class="mt-2 small"></div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                비밀번호 <span class="text-danger">*</span>
                            </label>
                            <input type="password" id="pw" name="pw" class="form-control" placeholder="Enter Password" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                비밀번호 확인 <span class="text-danger">*</span>
                            </label>
                            <input type="password" id="pw_repeat" name="pw-repeat" class="form-control" placeholder="Repeat Password" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                이름 <span class="text-danger">*</span>
                            </label>
                            <input type="text" id="name" name="name" class="form-control" placeholder="Enter Your Name" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label fw-bold">
                                이메일 <span class="text-danger">*</span>
                            </label>
                            <input type="email" id="email" name="email" class="form-control" placeholder="Enter Your Email" required>
                        </div>

                        <div class="d-grid d-sm-flex gap-2">
                            <button type="button" class="btn btn-outline-primary w-100 py-2" onclick="location.href='/member/loginform'">
                                이미 회원이라면 <br class="d-none d-sm-block"> 로그인하러 가기
                            </button>
                            <button type="button" id="bt_signup" class="btn btn-primary w-100 py-2">
                                회원가입
                            </button>
                        </div>
                    </form>

                </div>
 </div> </div> </div>
</section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>
    <script>
        let idChecked = false;
        let nameChecked = false;
        let emailChecked = false;

        $("#checkId").click(function () {
            const id = $("#id").val().trim();

            if (id === "") {
                alert("아이디를 입력하세요.");
                $("#id").focus();
                return;
            }

            $.ajax({
                url: "/member/checkId",
                type: "POST",
                data: { id },
                success: function (res) {
                    if (res.success) {
                        $("#idCheckResult").text(res.message).css("color", "green");
                        idChecked = true;
                    } else {
                        $("#idCheckResult").text(res.message).css("color", "red");
                        idChecked = false;
                    }
                },
                error: function () {
                    alert("서버 오류가 발생했습니다.");
                }
            });
        });

        $("#name, #email").on("input", function () {
            nameChecked = $("#name").val().trim() !== "";
            emailChecked = $("#email").val().trim() !== "";
        });

        function regist() {
            const pw = $("#pw").val();
            const pwRepeat = $("#pw_repeat").val();

            if (pw !== pwRepeat) {
                alert("비밀번호와 비밀번호 확인이 일치하지 않습니다.");
                $("#pw_repeat").focus();
                return;
            }

            $.ajax({
                url: "/member/regist",
                type: "POST",
                data: $("#form1").serialize(),
                success: function (result) {
                	if(result.success) {
                        alert(result.message);
                        location.href = "/member/successregist"; // 성공 시 이동
                    } else {
                        alert(result.message); // 실패 시 alert만
                        // 필요하면 입력창 포커스도 줄 수 있음
                    }
                },
                error: function (xhr) {
                	alert("서버 오류가 발생했습니다.");
                }
            });
        }

        $("#bt_signup").click(function () {
            if (!idChecked) {
                alert("아이디 중복 확인을 해주세요.");
                return;
            }
            if (!nameChecked) {
                alert("이름은 필수 입력 사항입니다.");
                return;
            }
            if (!emailChecked) {
                alert("이메일은 필수 입력 사항입니다.");
                return;
            }
            regist();
        });
    </script>
