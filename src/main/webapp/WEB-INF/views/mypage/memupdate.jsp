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

<div class="page-header text-center">
    <div class="container">
        <h1>회원 정보 수정</h1>
        <p>정보를 수정 후 저장하세요</p>
    </div>
</div>

<div class="container pb-5">
    <div class="row">

        <div class="col-lg-3 mb-4">
            <%@ include file="/WEB-INF/views/main/inc/mypageSidebar.jsp" %>
        </div>

        <div class="col-lg-9">
            <div class="card card-custom p-5">

                <form id="form1" style="max-width:600px; margin:auto;">

                    <div class="mb-4">
                        <label class="form-label fw-bold">아이디</label>
                        <input type="text"
                               name="id"
                               class="form-control"
                               value="${sessionScope.member.id}"
                               readonly>
                        <small class="text-muted">아이디는 변경할 수 없습니다.</small>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">
                            이름 <span class="text-danger">*</span>
                        </label>
                        <input type="text"
                               name="name"
                               class="form-control"
                               value="${sessionScope.member.name}"
                               required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">
                            이메일 <span class="text-danger">*</span>
                        </label>
                        <input type="email"
                               name="email"
                               class="form-control"
                               value="${sessionScope.member.email}"
                               required>
                    </div>

                    <div class="d-grid">
                        <button type="button"
                                id="bt_update"
                                class="btn btn-primary btn-pill">
                            회원 정보 수정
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
function updateMember() {
    $.ajax({
        url: "/member/update",
        type: "POST",
        data: $("#form1").serialize(),
        success: function(result) {
            alert(result.message);
            location.href = "/mypage/successupdate";
        },
        error: function() {
            alert("회원 정보 수정 실패");
        }
    });
}

$("#bt_update").click(function() {
    updateMember();
});
</script>