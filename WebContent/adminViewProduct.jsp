<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.diu.service.impl.ProductServiceImpl,com.diu.beans.ProductBean,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Admin | View Products</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS (match index) -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-products.css?v=4">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body>

<%
  // Access guard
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

  // Data (same logic as index if you want search/type support)
  ProductServiceImpl prodDao = new ProductServiceImpl();
  List<ProductBean> products = new ArrayList<ProductBean>();

  String search = request.getParameter("search");
  String type   = request.getParameter("type");
  String message = "All Products";
  if (search != null && !search.trim().isEmpty()) {
    products = prodDao.searchAllProducts(search.trim());
    message = "Showing Results for '" + search + "'";
  } else if (type != null && !type.trim().isEmpty()) {
    products = prodDao.getAllProductsByType(type.trim());
    message = "Showing Results for '" + type + "'";
  } else {
    products = prodDao.getAllProducts();
  }
  if (products == null || products.isEmpty()) {
    message = "No items found" + ((search!=null && !search.isEmpty()) ? (" for '" + search + "'") : (type!=null && !type.isEmpty() ? (" for '" + type + "'") : "")) + ". Showing all products.";
    products = prodDao.getAllProducts();
  }
%>

<!-- Animated Background Layer (same as index) -->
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

<main class="products-wrap">
  <div class="container">
    <header class="products-head text-center">
      <h2 class="products-title"><%=message%></h2>
    </header>

    <!-- Same grid markup as index (no Bootstrap cols) -->
    <div class="product-grid">
      <%
        for (ProductBean p : products) {
          String desc = p.getProdInfo() == null ? "" : p.getProdInfo();
          desc = desc.substring(0, Math.min(desc.length(), 180));
      %>
      <article class="product-card">
        <div class="panel-body">
          <figure class="product-media">
            <img class="product-img img-responsive center-block"
                 src="./ShowImage?pid=<%=p.getProdId()%>" alt="<%=p.getProdName()%>">
          </figure>

          <h4 class="product-name">
            <a href="productDetails.jsp?id=<%=p.getProdId()%>"><%=p.getProdName()%></a>
          </h4>

          <p class="product-desc"><%=desc%>...</p>

          <div class="product-meta">
            <div class="product-price">Tk <strong><%=p.getProdPrice()%></strong></div>
            <div class="product-actions">
              <a class="btn btn-default btn-xs" href="updateProductById.jsp?id=<%=p.getProdId()%>">Edit</a>
              <a class="btn btn-danger btn-xs" href="removeProduct.jsp?id=<%=p.getProdId()%>">Remove</a>
            </div>
          </div>
        </div>
      </article>
      <% } %>
    </div>
  </div>
</main>

<!-- Footer (unchanged) -->
<jsp:include page="footer.jsp" />

<!-- Scroll variable + grow-from-bottom for product cards -->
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
    var cards=[].slice.call(document.querySelectorAll('.product-card'));
    var SCALE_MIN=0.50, TRANSLATE_START=160, CENTER_FRAC=0.5, START_FRAC=0.92;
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