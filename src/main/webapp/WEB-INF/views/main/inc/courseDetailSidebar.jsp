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
        <strong>Course Home</strong>
    </div>
    <div class="card-body p-0">
        <ul class="nav flex-column nav-pills side-menu">

            <!-- 홈 -->
            <li class="nav-item">
                <a href="/watch/coursehome?course_id=${courseId}"
                   class="nav-link rounded-0 ${currentSide eq 'coursehome' ? 'active' : ''}">
                    <i class="fa fa-home mr-2"></i> 홈(강좌홈)
                </a>
            </li>

            <% if (member != null && "student".equals(member.getRole())) { %>
                <!-- 학생일 경우 -->
                <li class="nav-item">
                    <a href="/watch/lecturelist?course_id=${courseId}"
                       class="nav-link rounded-0 ${currentSide eq 'watchlecture' ? 'active' : ''}">
                        <i class="fa fa-folder-open mr-2"></i> 강의 보러가기
                    </a>
                </li>
                
                <li class="nav-item">
                    <a href="/mypage"
                       class="nav-link rounded-0 ${currentSide eq 'gomypage' ? 'active' : ''}">
                        <i class="fa fa-folder-open mr-2"></i> 내 강의실로 돌아가기
                    </a>
                </li>

            <% } else if (member != null && "teacher".equals(member.getRole())) { %>
                <!-- 선생일 경우 -->
                <li class="nav-item">
                    <a href="/management/lecturelist?course_id=${courseId}"
                       class="nav-link rounded-0 ${currentSide eq 'addlecture' ? 'active' : ''}">
                        <i class="fa fa-folder-plus mr-2"></i> 강의 추가
                    </a>
                </li>

                <li class="nav-item">
                    <a href="/watch/watchdraft?course_id=${courseId}"
                       class="nav-link rounded-0 ${currentSide eq 'watchdraft' ? 'active' : ''}">
                        <i class="fa fa-folder-open mr-2"></i> 강의 미리 보기
                    </a>
                </li>

                <li class="nav-item">
                    <a href="/management"
                       class="nav-link rounded-0 ${currentSide eq 'gomanagement' ? 'active' : ''}">
                        <i class="fa fa-list mr-2"></i> 내 강좌 목록으로 돌아가기
                    </a>
                </li>
            <% } %>

        </ul>
    </div>
</div>