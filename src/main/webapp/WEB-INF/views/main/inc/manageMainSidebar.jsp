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
        <strong>Manage Course</strong>
    </div>
    <div class="card-body p-0">
        <ul class="nav flex-column nav-pills side-menu">

            <!-- 홈 -->
            <li class="nav-item">
                <a href="/management"
                   class="nav-link rounded-0 <%= "main".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                    <i class="fa fa-home mr-2"></i> 홈(내 강좌 목록)
                </a>
            </li>

            
            <li class="nav-item">
                <a href="/management/courseregistform"
                   class="nav-link rounded-0 <%= "addcourse".equals(request.getAttribute("currentSide")) ? "active" : "" %>">
                    <i class="fa fa-folder-open mr-2"></i> 강좌 추가
                </a>
            </li>

        </ul>
    </div>
</div>