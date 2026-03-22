<%@ page contentType="text/html; charset=UTF-8" %>
<style>
/* 사이드 메뉴 기본 검정 */
.side-menu .nav-link {
  color: #000 !important;
}

/* 선택된 것만 파랑 */
.side-menu .nav-link.active {
  color: #2878EB !important;
  background-color: transparent !important;
}
</style>
<div class="card shadow-sm mb-4">
    <div class="card-header bg-primary text-white text-center">
        <strong>My Page</strong>
    </div>
    <div class="card-body p-0">
        <ul class="nav flex-column nav-pills side-menu">

            <!-- 홈 -->
            <li class="nav-item">
                <a href="/mypage"
                   class="nav-link rounded-0 <%= "main".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                    <i class="fa fa-home mr-2"></i> 홈(내강의실)
                </a>
            </li>

            <!-- 포트폴리오 -->
            <li class="nav-item">
                <a href="/mypage/portfolio"
                   class="nav-link rounded-0 <%= "portfolio".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                    <i class="fa fa-folder-open mr-2"></i> 나의 포트폴리오
                </a>
            </li>

            <!-- 회원관리 -->
            <li class="nav-item">
               <a href="#memberSubmenu" data-toggle="collapse"
   class="nav-link rounded-0 <%= 
   ("updateform".equals(request.getAttribute("currentSide")) ||
    "changepw".equals(request.getAttribute("currentSide")) ||
    "delete".equals(request.getAttribute("currentSide")))
    ? "active" : "" %>">
                    <i class="fa fa-user-cog mr-2"></i> 회원관리
                </a>

                <div class="collapse <%= 
                    ("updateform".equals(request.getAttribute("currentSide")) ||
                     "changepw".equals(request.getAttribute("currentSide")) ||
                     "delete".equals(request.getAttribute("currentSide"))) 
                     ? "show" : "" %>" 
                     id="memberSubmenu">

                    <ul class="nav flex-column ml-3">

                        <li class="nav-item">
                            <a href="/mypage/updateform"
                               class="nav-link rounded-0 <%= "updateform".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                                회원정보수정
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="/mypage/changepw"
                               class="nav-link rounded-0 <%= "changepw".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                                비밀번호 변경
                            </a>
                        </li>

                        <li class="nav-item">
                            <a href="/mypage/delete"
                               class="nav-link rounded-0 <%= "delete".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                                회원 탈퇴
                            </a>
                        </li>

                    </ul>
                </div>
            </li>

        </ul>
    </div>
</div>