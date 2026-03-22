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
        <h1>회원 탈퇴</h1>
        <p>계정을 삭제하면 모든 정보가 영구적으로 제거됩니다</p>
    </div>
</div>

<div class="container pb-5">
    <div class="row">

        <div class="col-lg-3 mb-4">
            <%@ include file="/WEB-INF/views/main/inc/mypageSidebar.jsp" %>
        </div>

        <div class="col-lg-9">
            <div class="card card-custom p-5 text-center">

                <div class="alert alert-danger">
                    탈퇴 시 모든 정보가 영구적으로 삭제되며 복구할 수 없습니다.
                </div>

                <p class="mb-4">정말로 탈퇴하시겠습니까?</p>

                <button type="button"
                        class="btn btn-danger btn-pill px-5"
                        onclick="confirmDelete()">
                    탈퇴 진행하기
                </button>

            </div>
        </div>

    </div>
</div>

<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>

<script>
    function confirmDelete() {
        if(confirm("다시 한번 확인합니다. 정말 탈퇴하시겠습니까?")) {
            $.ajax({
                url: "/member/delete",
                type: "POST",
                success: function(res) { alert(res.message); location.href="/"; },
                error: function() { alert("실패하였습니다."); }
            });
        }
    }
</script>