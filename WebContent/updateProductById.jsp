<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Update Product</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Shipped পেজের মতই অর্ডারে CSS -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-update.css?v=5">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">

  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

  <!-- সার্চ হাইডের অতিরিক্ত শক্তিশালী CSS (fallback) -->
  <style>
    body.page-admin-updateid .home-hero form,
    body.page-admin-updateid .hero form,
    body.page-admin-updateid .home-hero .search,
    body.page-admin-updateid .hero .search,
    body.page-admin-updateid .searchbar,
    body.page-admin-updateid form[role="search"],
    body.page-admin-updateid [role="search"],
    body.page-admin-updateid input[type="search"],
    body.page-admin-updateid input[placeholder*="Search" i],
    body.page-admin-updateid [id*="search" i],
    body.page-admin-updateid [class*="search" i] {
      display: none !important;
    }
  </style>
</head>
<body class="page-admin-updateid">
<%
  /* Auth check (original logic অনুযায়ী) */
  String userType = (String) session.getAttribute("usertype");
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");

  if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login As Admin!!");
    return;
  } else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }
%>

<!-- Shipped-এর মতই animated bg -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<%
  // শুধু সার্চ লুকাতে সংকেত (header পরিবর্তন লাগবে না)
  request.setAttribute("hideSearch", true);
%>
<jsp:include page="header.jsp" />

<%
  String message = request.getParameter("message");
%>

<main class="update-wrap">
  <div class="container">
    <section class="update-card update-card--sm">
      <header class="update-head text-center">
        <h2 class="update-title">Product Update Form</h2>
        <% if (message != null) { %>
          <p class="update-msg"><%=message%></p>
        <% } %>
      </header>

      <form action="updateProduct.jsp" method="post" class="update-form">
        <div class="form-group">
          <label for="prod_id">Product Id</label>
          <input type="text" id="prod_id" name="prodid" class="form-control" placeholder="Enter Product Id" required>
        </div>

        <div class="form-actions">
          <a href="adminViewProduct.jsp" class="btn btn-default btn-cancel">Cancel</a>
          <button type="submit" class="btn btn-success btn-update">Update Product</button>
        </div>
      </form>
    </section>
  </div>
</main>

<jsp:include page="footer.jsp" />

<!-- jQuery fallback: যেকোনো সার্চ UI থাকলে hide -->
<script>
  $(function(){
    var sels = '.home-hero form, .hero form, .searchbar, .search, form[role="search"], #searchForm, #search, #searchbar, .search-box, #search-box, input[type="search"], input[placeholder*="Search"]';
    $(sels).each(function(){ $(this).closest('form, .home-hero, .hero, .searchbar, .search').addBack().hide(); });
  });
</script>
</body>
</html>