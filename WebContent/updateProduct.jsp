<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.diu.service.impl.*,com.diu.beans.*,com.diu.service.*,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Update Product</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts (Shipped-এর মত) -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS: Shipped-এর মত অর্ডার -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-update.css?v=4">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>

  <!-- Ultra-strong CSS fallback: যাই হোক সার্চ লুকাবে -->
  <style>
    body.page-admin-update .home-hero form,
    body.page-admin-update .hero form,
    body.page-admin-update .home-hero .search,
    body.page-admin-update .hero .search,
    body.page-admin-update .searchbar,
    body.page-admin-update form[role="search"],
    body.page-admin-update [role="search"],
    body.page-admin-update input[type="search"],
    body.page-admin-update input[placeholder*="Search" i],
    body.page-admin-update input[name*="search" i],
    body.page-admin-update [id*="search" i],
    body.page-admin-update [class*="search" i] {
      display: none !important;
      visibility: hidden !important;
      height: 0 !important;
      margin: 0 !important;
      padding: 0 !important;
      border: 0 !important;
    }
    body.page-admin-update .home-hero,
    body.page-admin-update .hero { padding-bottom: 12px; }
  </style>
</head>
<body class="page-admin-update">
<%
  /* Auth + product fetch */
  String utype  = (String) session.getAttribute("usertype");
  String uname  = (String) session.getAttribute("username");
  String pwd    = (String) session.getAttribute("password");
  String prodid = request.getParameter("prodid");

  ProductBean product = null;
  if (prodid != null) {
    product = new ProductServiceImpl().getProductDetails(prodid);
  }

  if (prodid == null || product == null) {
    response.sendRedirect("updateProductById.jsp?message=Please Enter a valid product Id");
    return;
  } else if (utype == null || !"admin".equals(utype)) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
    return;
  } else if (uname == null || pwd == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }
%>

<!-- Shipped-এর মত animated background -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<%
  // Header-কে ইঙ্গিত (header.jsp বদলাতে হবে না)
  request.setAttribute("hideSearch", true);
%>

<!-- একই header -->
<jsp:include page="header.jsp" />

<%
  String message = request.getParameter("message");
  String ptype   = product.getProdType();
%>

<main class="update-wrap">
  <div class="container">
    <section class="update-card">
      <header class="update-head text-center">
        <figure class="product-thumb">
          <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Current product image">
        </figure>
        <h2 class="update-title">Product Update Form</h2>
        <% if (message != null) { %>
          <p class="update-msg"><%=message%></p>
        <% } %>
      </header>

      <form action="./UpdateProductSrv" method="post" class="update-form">
        <input type="hidden" name="pid" value="<%=product.getProdId()%>">

        <div class="form-row">
          <div class="form-group">
            <label for="prod_name">Product Name</label>
            <input type="text" id="prod_name" name="name" class="form-control"
                   placeholder="Enter Product Name" value="<%=product.getProdName()%>" required>
          </div>

          <div class="form-group">
            <label for="producttype">Product Type</label>
            <select id="producttype" name="type" class="form-control" required>
              <option value="mobile"  <%= "mobile".equalsIgnoreCase(ptype)  ? "selected" : "" %>>MOBILE</option>
              <option value="tv"      <%= "tv".equalsIgnoreCase(ptype)      ? "selected" : "" %>>TV</option>
              <option value="camera"  <%= "camera".equalsIgnoreCase(ptype)  ? "selected" : "" %>>CAMERA</option>
              <option value="laptop"  <%= "laptop".equalsIgnoreCase(ptype)  ? "selected" : "" %>>LAPTOP</option>
              <option value="tablet"  <%= "tablet".equalsIgnoreCase(ptype)  ? "selected" : "" %>>TABLET</option>
              <option value="speaker" <%= "speaker".equalsIgnoreCase(ptype) ? "selected" : "" %>>SPEAKER</option>
              <option value="other"   <%= "other".equalsIgnoreCase(ptype)   ? "selected" : "" %>>Some Other Appliances</option>
            </select>
          </div>
        </div>

        <div class="form-group">
          <label for="prod_info">Product Description</label>
          <textarea id="prod_info" name="info" class="form-control" rows="4"
                    placeholder="Enter product description" required><%=product.getProdInfo()%></textarea>
        </div>

        <div class="form-row">
          <div class="form-group">
            <label for="prod_price">Unit Price</label>
            <input type="number" id="prod_price" name="price" class="form-control"
                   placeholder="Enter Unit Price" value="<%=product.getProdPrice()%>" required>
          </div>

          <div class="form-group">
            <label for="prod_qty">Stock Quantity</label>
            <input type="number" id="prod_qty" name="quantity" class="form-control"
                   placeholder="Enter Stock Quantity" value="<%=product.getProdQuantity()%>" required>
          </div>
        </div>

        <div class="form-actions">
          <button formaction="adminViewProduct.jsp" class="btn btn-default btn-cancel" type="submit">Cancel</button>
          <button type="submit" class="btn btn-success btn-update">Update Product</button>
        </div>
      </form>
    </section>
  </div>
</main>

<!-- একই footer (footer.jsp ব্যবহার করুন) -->
<jsp:include page="footer.jsp" />

<!-- jQuery fallback: যেকোনো সার্চ এলিমেন্ট থাকলে closest form/র‍্যাপার হাইড করবে -->
<script>
  $(function(){
    var $candidates = $(
      '.home-hero form, .hero form, .searchbar, .search, form[role="search"],' +
      '#searchForm, #search, #searchbar, .search-box, #search-box, input[type="search"], input[placeholder*="Search"]'
    );
    $candidates.each(function(){
      var $el = $(this);
      var $wrap = $el.closest('form').length ? $el.closest('form') : ($el.closest('.home-hero, .hero, .searchbar, .search').length ? $el.closest('.home-hero, .hero, .searchbar, .search') : $el);
      $wrap.css({display:'none', visibility:'hidden', height:0, margin:0, padding:0, border:0});
    });
  });
</script>
</body>
</html>