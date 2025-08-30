<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.diu.service.impl.*,com.diu.service.*,com.diu.beans.*,java.util.*,javax.servlet.ServletOutputStream,java.io.*"%>
<!DOCTYPE html>
<html>
<head>
  <title>DIU Shopping Mart</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/home-products.css?v=3"><!-- v=3: grow-on-scroll -->
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body>

<!-- Animated Background Layer -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<%
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");
  String userType = (String) session.getAttribute("usertype");
  boolean isValidUser = !(userType == null || userName == null || password == null || !userType.equals("customer"));

  ProductServiceImpl prodDao = new ProductServiceImpl();
  List<ProductBean> products = new ArrayList<ProductBean>();

  String search = request.getParameter("search");
  String type = request.getParameter("type");
  String message = "All Products";
  if (search != null) {
    products = prodDao.searchAllProducts(search);
    message = "Showing Results for '" + search + "'";
  } else if (type != null) {
    products = prodDao.getAllProductsByType(type);
    message = "Showing Results for '" + type + "'";
  } else {
    products = prodDao.getAllProducts();
  }
  if (products.isEmpty()) {
    message = "No items found for the search '" + (search != null ? search : type) + "'";
    products = prodDao.getAllProducts();
  }
%>

<jsp:include page="header.jsp" />

<main class="products-wrap">
  <div class="container">
    <header class="products-head text-center">
      <h2 class="products-title"><%=message%></h2>
      <p id="message" class="products-subtitle" aria-live="polite"></p>
    </header>

    <!-- Pure CSS Grid; each product is a single card -->
    <div class="product-grid">
      <%
        for (ProductBean product : products) {
          int cartQty = new CartServiceImpl().getCartItemCount(userName, product.getProdId());
          String description = product.getProdInfo();
          if (description == null) { description = ""; }
          description = description.substring(0, Math.min(description.length(), 180));
      %>
      <article class="product-card panel">
        <div class="panel-body">
          <figure class="product-media">
            <img class="product-img img-responsive center-block"
                 src="./ShowImage?pid=<%=product.getProdId()%>"
                 alt="<%=product.getProdName()%>">
          </figure>

          <h4 class="product-name"><%=product.getProdName()%></h4>
          <p class="product-desc"><%=description%>...</p>

          <div class="product-meta">
            <div class="product-price">Tk <strong><%=product.getProdPrice()%></strong></div>
            <div class="product-actions">
              <form method="post" class="product-form">
              <% if (cartQty == 0) { %>
                <button type="submit"
                        formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
                        class="btn btn-success btn-xs btn-add">Add to Cart</button>
                <button type="submit"
                        formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=1"
                        class="btn btn-primary btn-xs btn-buy">Buy Now</button>
              <% } else { %>
                <button type="submit"
                        formaction="./AddtoCart?uid=<%=userName%>&pid=<%=product.getProdId()%>&pqty=0"
                        class="btn btn-danger btn-xs btn-remove">Remove</button>
                <button type="submit"
                        formaction="cartDetails.jsp"
                        class="btn btn-success btn-xs btn-checkout">Checkout</button>
              <% } %>
              </form>
            </div>
          </div>
        </div>
      </article>
      <% } %>
    </div>
  </div>
</main>

<jsp:include page="footer.jsp" />

<!-- Scroll → CSS variable (parallax control) -->
<script>
  (function() {
    var root = document.documentElement, nav = document.querySelector('.navbar.navbar-default');
    var ticking = false;
    function onScroll() {
      if (!ticking) {
        window.requestAnimationFrame(function() {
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

  // Grow-from-bottom effect: cards start tiny near bottom and grow to full at center
  (function() {
    var cards = Array.prototype.slice.call(document.querySelectorAll('.product-card'));
    var SCALE_MIN = 0.50;       // how small at the bottom
    var TRANSLATE_START = 160;  // px vertical offset at the bottom
    var CENTER_FRAC = 0.50;     // viewport center (0..1)
    var START_FRAC  = 0.92;     // growth starts around bottom 92% (0..1)

    var ticking = false;
    function update() {
      var vh = window.innerHeight || document.documentElement.clientHeight;
      var startY  = vh * START_FRAC;
      var centerY = vh * CENTER_FRAC;

      for (var i = 0; i < cards.length; i++) {
        var c = cards[i];
        var r = c.getBoundingClientRect();
        var y = r.top + r.height / 2;                 // card center Y
        var progress = (startY - y) / (startY - centerY); // 0 at bottom, 1 at center
        if (progress < 0) progress = 0;
        if (progress > 1) progress = 1;

        var s  = SCALE_MIN + (1 - SCALE_MIN) * progress;
        var ty = TRANSLATE_START * (1 - progress);
        var op = 0.25 + 0.75 * progress;

        c.style.setProperty('--s',  s.toFixed(3));
        c.style.setProperty('--ty', ty.toFixed(1) + 'px');
        c.style.setProperty('--o',  op.toFixed(3));
      }
      ticking = false;
    }
    function requestTick() {
      if (!ticking) { ticking = true; requestAnimationFrame(update); }
    }

    window.addEventListener('scroll', requestTick, { passive: true });
    window.addEventListener('resize', requestTick);
    window.addEventListener('load', function(){ requestTick(); setTimeout(update, 50); });
    document.addEventListener('DOMContentLoaded', requestTick);
  })();
</script>

</body>
</html>