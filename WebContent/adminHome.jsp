<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Admin Home</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS (same base as index) -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-home.css?v=3">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body>

<%
  // Access guard (unchanged)
  String userType = (String) session.getAttribute("usertype");
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");
  if (userType == null || !"admin".equals(userType)) {
    response.sendRedirect("login.jsp?message=Access Denied, Login as admin!!");
    return;
  }
  if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }
%>

<!-- Animated Background Layer (same vibe as index) -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<!-- Header (unchanged) -->
<jsp:include page="header.jsp" />

<main class="admin-wrap">
  <div class="container">
    <header class="admin-head text-center">
      <h1 class="admin-title">Admin Dashboard</h1>
      <p class="admin-subtitle">Manage products and inventory</p>
    </header>

    <!-- Dashboard actions in same glass style -->
    <section class="action-grid">
      <a class="action-card" href="adminViewProduct.jsp">
        <span class="icon icon-green"><i class="fa fa-tags" aria-hidden="true"></i></span>
        <h3 class="card-title">View Products</h3>
        <p class="card-sub">Browse and manage product listings</p>
      </a>

      <a class="action-card" href="addProduct.jsp">
        <span class="icon icon-blue"><i class="fa fa-plus-circle" aria-hidden="true"></i></span>
        <h3 class="card-title">Add Product</h3>
        <p class="card-sub">Create a new product entry</p>
      </a>

      <a class="action-card" href="removeProduct.jsp">
        <span class="icon icon-red"><i class="fa fa-trash" aria-hidden="true"></i></span>
        <h3 class="card-title">Remove Product</h3>
        <p class="card-sub">Delete items from catalog</p>
      </a>

      <a class="action-card" href="updateProductById.jsp">
        <span class="icon icon-amber"><i class="fa fa-pencil" aria-hidden="true"></i></span>
        <h3 class="card-title">Update Product</h3>
        <p class="card-sub">Edit price and details by ID</p>
      </a>
    </section>
  </div>
</main>

<!-- Footer (unchanged) -->
<jsp:include page="footer.jsp" />

<!-- Scroll state + grow-from-bottom for dashboard tiles -->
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

  (function(){
    var cards=[].slice.call(document.querySelectorAll('.action-card'));
    var SCALE_MIN=0.55, TRANSLATE_START=140, CENTER_FRAC=0.5, START_FRAC=0.92;
    var ticking=false;
    function update(){
      var vh=window.innerHeight||document.documentElement.clientHeight;
      var startY=vh*START_FRAC, centerY=vh*CENTER_FRAC;
      cards.forEach(function(c){
        var r=c.getBoundingClientRect(), y=r.top+r.height/2;
        var p=(startY-y)/(startY-centerY); if(p<0)p=0; if(p>1)p=1;
        var s=SCALE_MIN+(1-SCALE_MIN)*p, ty=TRANSLATE_START*(1-p), o=0.25+0.75*p;
        c.style.setProperty('--s', s.toFixed(3));
        c.style.setProperty('--ty', ty.toFixed(1)+'px');
        c.style.setProperty('--o', o.toFixed(3));
      });
      ticking=false;
    }
    function req(){ if(!ticking){ ticking=true; requestAnimationFrame(update);} }
    window.addEventListener('scroll', req, {passive:true});
    window.addEventListener('resize', req);
    window.addEventListener('load', function(){ req(); setTimeout(update,50); });
    document.addEventListener('DOMContentLoaded', req);
  })();
</script>

</body>
</html>