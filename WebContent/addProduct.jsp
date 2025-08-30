<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Add Product</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- CSS (Shipped-এর মত অর্ডার) -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-update.css?v=5">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">

  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

  <!-- সার্চ হাইড fallback CSS -->
  <style>
    body.page-admin-add .home-hero form,
    body.page-admin-add .hero form,
    body.page-admin-add .home-hero .search,
    body.page-admin-add .hero .search,
    body.page-admin-add .searchbar,
    body.page-admin-add form[role="search"],
    body.page-admin-add [role="search"],
    body.page-admin-add input[type="search"],
    body.page-admin-add input[placeholder*="Search" i],
    body.page-admin-add [id*="search" i],
    body.page-admin-add [class*="search" i] {
      display: none !important;
    }
  </style>
</head>
<body class="page-admin-add">
<%
  /* Auth check */
  String userType = (String) session.getAttribute("usertype");
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");

  if (userType == null || !userType.equals("admin")) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
    return;
  } else if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }
%>

<!-- animated bg -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<%
  request.setAttribute("hideSearch", true);
%>
<jsp:include page="header.jsp" />

<%
  String message = request.getParameter("message");
%>

<main class="update-wrap">
  <div class="container">
    <section class="update-card">
      <header class="update-head text-center">
        <h2 class="update-title">Product Addition Form</h2>
        <% if (message != null) { %>
          <p class="update-msg"><%=message%></p>
        <% } %>
      </header>

      <form action="./AddProductSrv" method="post" enctype="multipart/form-data" class="update-form">
        <div class="form-row">
          <div class="form-group">
            <label for="prod_name">Product Name</label>
            <input type="text" id="prod_name" name="name" class="form-control" placeholder="Enter Product Name" required>
          </div>
          <div class="form-group">
            <label for="producttype">Product Type</label>
            <select name="type" id="producttype" class="form-control" required>
              <option value="mobile">MOBILE</option>
              <option value="tv">TV</option>
              <option value="camera">CAMERA</option>
              <option value="laptop">LAPTOP</option>
              <option value="tablet">TABLET</option>
              <option value="speaker">SPEAKER</option>
              <option value="other">Some Other Appliances</option>
            </select>
          </div>
        </div>

        <div class="form-group">
          <label for="prod_info">Product Description</label>
          <textarea name="info" id="prod_info" class="form-control" placeholder="Write a short description" required></textarea>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="prod_price">Unit Price</label>
            <input type="number" id="prod_price" name="price" class="form-control" placeholder="Enter Unit Price" required>
          </div>
          <div class="form-group">
            <label for="prod_qty">Stock Quantity</label>
            <input type="number" id="prod_qty" name="quantity" class="form-control" placeholder="Enter Stock Quantity" required>
          </div>
        </div>

        <div class="form-group">
          <label for="prod_img">Product Image</label>
          <input type="file" id="prod_img" name="image" class="form-control" required>
        </div>

        <div class="form-actions">
          <button type="reset" class="btn btn-warning btn-cancel">Reset</button>
          <button type="submit" class="btn btn-success btn-update">Add Product</button>
        </div>
      </form>
    </section>
  </div>
</main>

<jsp:include page="footer.jsp" />

<script>
  $(function(){
    var sels = '.home-hero form, .hero form, .searchbar, .search, form[role="search"], #searchForm, #search, #searchbar, .search-box, #search-box, input[type="search"], input[placeholder*="Search"]';
    $(sels).each(function(){ $(this).closest('form, .home-hero, .hero, .searchbar, .search').addBack().hide(); });
  });
</script>
</body>
</html>