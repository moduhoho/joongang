<%@page import="java.util.ArrayList"%>
<%@page import="java.util.TreeSet"%>
<%@page import="java.util.Set"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.ch.edukate.dto.Course" %>
<%@ page import="com.ch.edukate.dto.Category" %>
<%@ page import="java.util.List" %>
<%@ page language="java" pageEncoding="UTF-8"%>

<%
    // 1. 초기 데이터 및 파라미터 수집
    List<Course> allCourseList = (List<Course>)request.getAttribute("courseList");
    String selectedCat = request.getParameter("category"); 
    if (selectedCat == null || selectedCat.isEmpty()) selectedCat = "all";

    String keyword = request.getParameter("keyword");
    if (keyword == null) keyword = "";
    
    // 2. 카테고리 목록 추출 (필터링 전 전체 리스트 기준)
    Set<String> categoryNames = new TreeSet<>(); 
    if (allCourseList != null) {
        for(Course c : allCourseList) {
            if(c.getCategory() != null) {
                categoryNames.add(c.getCategory().getCategory_name());
            }
        }
    }

    // 3. 선택된 카테고리에 맞게 리스트 필터링
    List<Course> filteredList = new ArrayList<>();
    if (allCourseList != null) {
        for(Course c : allCourseList) {
            String cName = (c.getCategory() != null) ? c.getCategory().getCategory_name() : "미분류";
            if(selectedCat.equals("all") || cName.equals(selectedCat)) {
                filteredList.add(c);
            }
        }
    }

    // 4. 페이징 계산 (필터링된 리스트 기준)
    int totalRecord = filteredList.size(); 
    int pageSize = 9; 
    int blockSize = 5; 
    int totalPage = (int)Math.ceil((double)totalRecord / pageSize);

    int currentPage = 1;
    if(request.getParameter("currentPage") != null){
        currentPage = Integer.parseInt(request.getParameter("currentPage"));
    }

    // 블럭 페이징 계산
    int firstPage = currentPage - (currentPage - 1) % blockSize;
    int lastPage = firstPage + blockSize - 1;
    if (lastPage > totalPage) lastPage = totalPage;

    int curPos = (currentPage - 1) * pageSize;
%>

<style>
.course-card {
  background: white;
  border-radius: 20px;
  overflow: hidden;
  box-shadow: 0 10px 25px rgba(0,0,0,0.05);
  transition: all 0.3s;
}

.course-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 40px rgba(0,0,0,0.08);
}

.course-thumbnail img {
  width: 100%;
  height: 200px;
  object-fit: cover;
}

.course-body {
  padding: 20px;
}

.course-title {
  font-weight: 600;
  margin-bottom: 10px;
}

.course-desc {
  font-size: 0.9rem;
  color: #6b7280;
  min-height: 48px;
}

.course-meta {
  display: flex;
  justify-content: space-between;
  font-size: 0.85rem;
  color: #9ca3af;
}

.btn-course {
  border: none;
  color: white;
  border-radius: 30px;
  font-weight: 500;
}

.btn-course:hover {
  opacity: 0.9;
}
</style>
<%@ include file="/WEB-INF/views/main/inc/header_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/header.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/navbar.jsp" %>

<div class="container-fluid bg-primary py-5 mb-5 shadow-sm">
    <div class="container text-center">
        <h1 class="text-white display-5 fw-bold mb-4">강좌 찾기</h1>
        
        <div class="mx-auto" style="max-width: 850px;">
            <form action="/courses" method="get" id="searchForm" class="mb-3">
                <div class="row g-2 bg-white rounded-pill p-2 shadow-lg">
                    <div class="col-md-3">
                        <select class="form-select border-0 h-100 ps-4" name="category" onchange="this.form.submit()" style="box-shadow: none;">
                            <option value="all" <%= "all".equals(selectedCat) ? "selected" : "" %>>전체 카테고리</option>
                            <% for(String name : categoryNames) { %>
                                <option value="<%= name %>" <%= name.equals(selectedCat) ? "selected" : "" %>><%= name %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="col-md-7 border-start">
                        <input type="text" name="keyword" value="<%= keyword %>" class="form-control border-0 h-100 ps-3" placeholder="강좌명을 입력하세요" style="box-shadow: none;">
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-danger w-100 h-100 rounded-pill fw-bold">검색</button>
                    </div>
                </div>
            </form>
            <div class="d-flex justify-content-center">
                <a href="/courses" class="btn btn-sm btn-outline-light rounded-pill px-4" style="border-width: 2px;">
                    <i class="bi bi-arrow-counterclockwise me-1"></i> 검색 조건 초기화
                </a>
            </div>
        </div>
    </div>
</div>


<section class="container mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4 class="fw-bold mb-0">검색 결과 <span class="text-primary"><%= totalRecord %></span>건</h4>
    </div>
    
    <div class="row g-4">
            <% 
                if(!filteredList.isEmpty()){
                    for(int i = 0; i < pageSize; i++){
                        if(curPos >= totalRecord) break;
                        Course course = filteredList.get(curPos++);
                        String cName = (course.getCategory() != null) ? course.getCategory().getCategory_name() : "미분류";
            %>
            <div class="col-md-4 mb-4">
			  <div class="course-card h-100">
			    
			    <div class="course-body">
				<p class="course-category">
			        <%= cName %>
			      </p>
			      <h5 class="course-title"><%= course.getTitle() %></h5>
			
			      <div class="course-meta">
			            <span>📅 <%= course.getStart_day() %> ~ <%= course.getLast_day() %></span>
			      </div>
			
			      <a href="/courses/coursedetail?course_id=<%= course.getCourse_id() %>"
			         class="btn btn-outline-primary w-100 rounded-pill">
			         자세히 보기
			      </a>
			    </div>
			  </div>
			</div>
            <%  
                    } 
                } else { 
            %>
            <div class="col-12 text-center">
                <p>해당 검색어에 부합하는 강좌가 없습니다.</p>
            </div>
            <% } %>
        </div> 

<div class="row mt-5">
    <div class="col-12">
        <nav aria-label="Page navigation">
            <div class="d-flex justify-content-center align-items-center gap-2 flex-wrap">
                <%-- 이전 버튼 (배경 없이 텍스트로만) --%>
                <% if(firstPage > 1){ %>
                    <a href="/courses?currentPage=<%=firstPage - 1%>&category=<%=selectedCat%>&keyword=<%=keyword%>" 
                       class="btn btn-link text-decoration-none text-dark px-3">이전</a>
                <% } %>

                <%-- 페이지 번호 --%>
                <% for(int i = firstPage; i <= lastPage; i++){ %>
                    <a href="/courses?currentPage=<%=i%>&category=<%=selectedCat%>&keyword=<%=keyword%>" 
                       class="btn border-0 bg-transparent <%= (i == currentPage) ? "text-primary fw-bold" : "text-dark" %>" 
                       style="width: 40px; height: 40px; display: flex; align-items: center; justify-content: center; font-size: 1.1rem;">
                        <%=i%>
                    </a>
                <% } %>

                <%-- 다음 버튼 (배경 없이 텍스트로만) --%>
                <% if(lastPage < totalPage){ %>
                    <a href="/courses?currentPage=<%=lastPage + 1%>&category=<%=selectedCat%>&keyword=<%=keyword%>" 
                       class="btn btn-link text-decoration-none text-dark px-3">다음</a>
                <% } %>
            </div>
        </nav>
    </div>
</div>
    </section>

<%@ include file="/WEB-INF/views/main/inc/footer.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/footer_link.jsp" %>
<%@ include file="/WEB-INF/views/main/inc/backtop.jsp" %>

<script>
function filterByCategory() {
const selected = document.getElementById('categorySelect').value;
    
    // 현재 URL에서 keyword 파라미터 값을 가져옵니다.
    const urlParams = new URLSearchParams(window.location.search);
    const keyword = urlParams.get('keyword') || "";

    // 카테고리와 키워드를 모두 포함하여 이동
    location.href = "/courses?category=" + encodeURIComponent(selected) 
                  + "&keyword=" + encodeURIComponent(keyword) 
                  + "&currentPage=1";
}
</script>