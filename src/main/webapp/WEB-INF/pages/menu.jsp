<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<header class="p-3 bg-dark text-white">
  <div class="container">
    <div class="d-flex flex-wrap align-items-center justify-content-center justify-content-lg-start">
      <ul class="nav nav-pills me-auto">
        <li class="nav-item">
          <a href="${pageContext.request.contextPath}/" class="nav-link ${activePage eq 'Home' ? 'active' : 'text-white'}">Parking Lot</a>
        </li>
        <li class="nav-item">
          <a href="${pageContext.request.contextPath}/about.jsp" class="nav-link ${activePage eq 'About' ? 'active' : 'text-white'}">About</a>
        </li>
        <li class="nav-item">
           <c:if test="${pageContext.request.isUserInRole('READ_CARS')}">
          <a href="${pageContext.request.contextPath}/Cars" class="nav-link ${activePage eq 'Cars' ? 'active' : 'text-white'}">Cars</a>
           </c:if>
        </li>
        <li class="nav-item">
             <c:if test="${pageContext.request.isUserInRole('READ_USERS')}">
                  <a href="${pageContext.request.contextPath}/Users" class="nav-link ${activePage eq 'Users' ? 'active' : 'text-white'}">Users</a>
             </c:if>
           </li>
      </ul>

      <ul class="navbar-nav">
              <li class="nav-item">
                <c:choose>
                  <c:when test="${pageContext.request.getRemoteUser() == null}">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/Login">Login</a>
                  </c:when>
                  <c:otherwise>
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/Logout">Logout</a>
                  </c:otherwise>
                </c:choose>
              </li>
            </ul>
    </div>
  </div>
</header>