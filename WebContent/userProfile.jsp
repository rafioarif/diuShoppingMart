<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.diu.service.impl.*,com.diu.service.*,com.diu.beans.*,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Profile Details</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts (same stack as other updated pages) -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS (align with cartDetails/orderDetails) -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-stock.css?v=3">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
  
  <style>
  .glass-card {
    background: rgba(255,255,255,0.16);
    border: 1px solid rgba(255,255,255,0.14);
    border-radius: 14px;
    padding: 20px;
    margin-bottom: 16px;
    box-shadow: 0 10px 20px rgba(0,0,0,0.18);
    backdrop-filter: blur(10px) saturate(120%);
    -webkit-backdrop-filter: blur(10px) saturate(120%);
  }
  .profile-card .profile-avatar {
    width: 120px; height: 120px; border-radius: 50%;
    object-fit: cover; background: rgba(255,255,255,.8);
    box-shadow: 0 6px 14px rgba(0,0,0,.14);
  }
  .profile-card .profile-name {
    margin-top: 12px; margin-bottom: 4px; font-weight: 800; color:#0d4423;
  }
  .profile-card .profile-username { margin-bottom: 16px; }
  .profile-card .profile-actions .btn { margin: 4px 6px; }

  .stock-table--profile th {
    color:#0b2f1b; font-weight: 800; background: rgba(255,255,255,0.08);
    border-right: 1px solid rgba(0,0,0,0.05);
  }
  .breadcrumb-glass {
    margin-top: 12px;
    background: rgba(255,255,255,0.16);
    border: 1px solid rgba(255,255,255,0.14);
    border-radius: 12px;
    padding: 6px 10px;
    backdrop-filter: blur(10px) saturate(120%);
    -webkit-backdrop-filter: blur(10px) saturate(120%);
  }
  .breadcrumb { margin: 0; background: transparent; }
  .breadcrumb > li + li:before { content: ">"; padding: 0 6px; color: #888; }
  .hero-banner .hero-search,
  .hero-banner form[role="search"] { display: none !important; }
</style>
</head>
<body class="page-profile">
<%
  // Session guard
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");
  if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }

  UserService dao = new UserServiceImpl();
  UserBean user = dao.getUserDetails(userName, password);
  if (user == null) {
    user = new UserBean("Test User", 98765498765L, "test@gmail.com", "ABC colony, Patna, bihar", 87659, "lksdjf");
  }
%>

<!-- Animated background layer (consistent with other pages) -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<jsp:include page="header.jsp" />

<!-- Hide only the hero search on this page; keep company name visible -->


<main class="stock-wrap">
  <div class="container">
    <header class="text-center">
      <h2 class="stock-title">Your Profile</h2>
    </header>

    <div class="row">
      <!-- Left: Profile summary card -->
      <div class="col-sm-12 col-md-4">
        <div class="glass-card profile-card text-center">
          <img src="<%=request.getContextPath()%>/images/profile.jpg" alt="Profile" class="profile-avatar">
          <h3 class="profile-name"><%= user.getName() %></h3>
          <p class="profile-username text-muted">@<%= userName %></p>

          <div class="profile-actions">
            <a href="<%=request.getContextPath()%>/orderDetails.jsp" class="btn btn-success">
              <span class="glyphicon glyphicon-list-alt"></span> My Orders
            </a>
            <a href="<%=request.getContextPath()%>/userHome.jsp" class="btn btn-default">
              <span class="glyphicon glyphicon-home"></span> Products
            </a>
          </div>
        </div>
      </div>

      <!-- Right: Details glass panel -->
      <div class="col-sm-12 col-md-8">
        <div class="table-glass">
          <div class="table-responsive">
            <table class="table table-hover table-sm stock-table stock-table--profile">
              <tbody>
                <tr>
                  <th style="width: 180px;">Full Name</th>
                  <td><%= user.getName() %></td>
                </tr>
                <tr>
                  <th>Email</th>
                  <td><%= user.getEmail() %></td>
                </tr>
                <tr>
                  <th>Phone</th>
                  <td><%= user.getMobile() %></td>
                </tr>
                <tr>
                  <th>Address</th>
                  <td><%= user.getAddress() %></td>
                </tr>
                <tr>
                  <th>Pin Code</th>
                  <td><%= user.getPinCode() %></td>
                </tr>
              </tbody>
            </table>
          </div>

          <!-- Quick links bar -->
          <div class="table-summary">
            <div class="row" style="margin:0;">
              <div class="col-xs-12 col-sm-6" style="padding:0 6px;">
                <a href="<%=request.getContextPath()%>/cartDetails.jsp" class="btn btn-default">
                  <span class="glyphicon glyphicon-shopping-cart"></span> View Cart
                </a>
              </div>
              <div class="col-xs-12 col-sm-6 text-right" style="padding:0 6px;">
                <a href="<%=request.getContextPath()%>/orderDetails.jsp" class="btn btn-success">
                  <span class="glyphicon glyphicon-list-alt"></span> View Orders
                </a>
              </div>
            </div>
          </div>
        </div>

        <!-- Breadcrumb (optional, compact style to match theme) -->
        <nav aria-label="breadcrumb" class="breadcrumb-glass">
          <ol class="breadcrumb">
            <li><a href="<%=request.getContextPath()%>/userHome.jsp">Home</a></li>
            <li class="active">User Profile</li>
          </ol>
        </nav>
      </div>
    </div>
  </div>
</main>

<%@ include file="footer.jsp" %>

<!-- Navbar scroll state (same as other pages) -->
<script>
  (function() {
    var root = document.documentElement, nav = document.querySelector('.navbar.navbar-default');
    var ticking = false;
    function onScroll() {
      if (!ticking) {
        requestAnimationFrame(function() {
          var y = window.scrollY || window.pageYOffset || 0;
          root.style.setProperty('--scrollY', String(y));
          if (nav) { if (y > 8) nav.classList.add('is-scrolled'); else nav.classList.remove('is-scrolled'); }
          ticking = false;
        });
        ticking = true;
      }
    }
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll();
  })();
</script>

<!-- Tiny helpers to match the glass look for profile -->

</body>
</html>