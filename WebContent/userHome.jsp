<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.diu.service.impl.*,com.diu.service.*,com.diu.beans.*,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>DIU Shopping Mart</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts (same as admin) -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS (same order as admin) -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=8"><!-- bump version -->
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/user-home.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body>
<%
  // Session guard
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");
  if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }

  ProductServiceImpl prodDao = new ProductServiceImpl();
  java.util.List<ProductBean> products;

  String search = request.getParameter("search");
  String type   = request.getParameter("type");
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

<!-- Animated Background Layer (same vibe as index/admin) -->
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
    <header class="text-center">
      <h2 class="section-title"><%=message%></h2>
    </header>

    <!-- Product Grid -->
    <div class="row products-grid">
      <%
        for (ProductBean product : products) {
          int cartQty = new CartServiceImpl().getCartItemCount(userName, product.getProdId());
          String description = product.getProdInfo();
          if (description == null) description = "";
          description = description.substring(0, Math.min(description.length(), 100));
          boolean inCart = cartQty > 0;
      %>
      <div class="col-sm-4">
        <div class="product-card" data-pid="<%=product.getProdId()%>" data-in-cart="<%= inCart ? "1" : "0" %>">
          <div class="product-thumb">
            <img src="./ShowImage?pid=<%=product.getProdId()%>" alt="Product">
          </div>
          <h3 class="product-name"><%=product.getProdName()%></h3>
          <p class="product-info"><%=description%><%= description.length() >= 100 ? ".." : "" %></p>
          <p class="product-price">Tk <%=product.getProdPrice()%></p>

          <!-- Button set (no forms => no page reload) -->
          <div class="product-actions">
            <% if (!inCart) { %>
              <button type="button" class="btn btn-success js-add"   data-uid="<%=userName%>" data-pid="<%=product.getProdId()%>">Add to Cart</button>
              <button type="button" class="btn btn-primary js-buy"   data-uid="<%=userName%>" data-pid="<%=product.getProdId()%>">Buy Now</button>
            <% } else { %>
              <button type="button" class="btn btn-danger  js-remove" data-uid="<%=userName%>" data-pid="<%=product.getProdId()%>">Remove From Cart</button>
              <button type="button" class="btn btn-success js-checkout">Checkout</button>
            <% } %>
          </div>
        </div>
      </div>
      <%
        }
      %>
    </div>
  </div>
</main>

<!-- Footer -->
<jsp:include page="footer.jsp" />

<!-- Scroll state (navbar) + product-card animation + AJAX cart handlers -->
<script>
  // Navbar scroll state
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

  // Grow-from-bottom for product cards (same constants/curve as admin-home)
  (function(){
    var cards=[].slice.call(document.querySelectorAll('.product-card'));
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

  // ---- AJAX cart handlers (no page reload) ----
  (function(){
    function getCartCountEl(){ return document.getElementById('cartCount'); }
    function getCartCount(){
      var el=getCartCountEl(); if(!el) return 0;
      var v=parseInt(el.getAttribute('data-count')||el.textContent||'0',10); return isNaN(v)?0:v;
    }
    function setCartCount(n){
      var el=getCartCountEl(); if(!el) return;
      el.setAttribute('data-count', String(n));
      el.textContent = String(n);
    }
    function incCartCount(delta){
      var n=getCartCount()+delta; if(n<0) n=0; setCartCount(n);
    }

    async function callCart(uid, pid, pqty){
      // Uses the same servlet endpoints; we ignore any redirect content
      var url = './AddtoCart?uid=' + encodeURIComponent(uid) + '&pid=' + encodeURIComponent(pid) + '&pqty=' + encodeURIComponent(pqty) + '&_=' + Date.now();
      try {
        await fetch(url, { method:'POST', credentials:'same-origin', redirect:'manual' });
        return true;
      } catch(e){ console.error('Cart request failed', e); return false; }
    }

    function toggleButtons(card, inCart){
      var actions = card.querySelector('.product-actions');
      if(!actions) return;
      actions.innerHTML = inCart
        ? ('<button type="button" class="btn btn-danger js-remove" data-uid="'+actions.dataset.uid+'" data-pid="'+card.dataset.pid+'">Remove From Cart</button>'
          +'<button type="button" class="btn btn-success js-checkout">Checkout</button>')
        : ('<button type="button" class="btn btn-success js-add" data-uid="'+actions.dataset.uid+'" data-pid="'+card.dataset.pid+'">Add to Cart</button>'
          +'<button type="button" class="btn btn-primary js-buy" data-uid="'+actions.dataset.uid+'" data-pid="'+card.dataset.pid+'">Buy Now</button>');
      card.setAttribute('data-in-cart', inCart ? '1' : '0');
    }

    // Seed uid into each actions block (so we don't repeat it on every button)
    document.querySelectorAll('.product-card .product-actions').forEach(function(act){
      var btn = act.querySelector('[data-uid]');
      if(btn){ act.dataset.uid = btn.getAttribute('data-uid'); }
    });

    document.addEventListener('click', async function(e){
      var t = e.target;

      // Add to Cart
      if(t.classList.contains('js-add')){
        var uid=t.getAttribute('data-uid'), pid=t.getAttribute('data-pid');
        var card=t.closest('.product-card');
        if(!uid||!pid||!card) return;
        t.disabled = true;
        var ok = await callCart(uid, pid, 1);
        t.disabled = false;
        if(ok){
          toggleButtons(card, true);
          // Assume adding this product increases count by 1
          incCartCount(1);
        }
      }

      // Remove From Cart
      if(t.classList.contains('js-remove')){
        var uid2=t.getAttribute('data-uid'), pid2=t.getAttribute('data-pid');
        var card2=t.closest('.product-card');
        if(!uid2||!pid2||!card2) return;
        t.disabled = true;
        var ok2 = await callCart(uid2, pid2, 0);
        t.disabled = false;
        if(ok2){
          toggleButtons(card2, false);
          // Assume removing this product decreases count by 1
          incCartCount(-1);
        }
      }

      // Buy Now: add then go to cart (this will navigate)
      if(t.classList.contains('js-buy')){
        var uid3=t.getAttribute('data-uid'), pid3=t.getAttribute('data-pid');
        t.disabled = true;
        var ok3 = await callCart(uid3, pid3, 1);
        t.disabled = false;
        if(ok3){ window.location.href = 'cartDetails.jsp'; }
      }

      // Checkout button just navigates
      if(t.classList.contains('js-checkout')){
        window.location.href = 'cartDetails.jsp';
      }
    });
  })();
</script>
</body>
</html>