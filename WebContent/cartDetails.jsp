<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.diu.service.impl.*,com.diu.beans.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Your Cart</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts (same as shipped/unshipped pages) -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS (same order as shippedItems.jsp) -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-stock.css?v=3"><!-- glass table styles -->
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
  
  <style>
  /* Hide only the search section inside the hero on this page */
  .hero-banner .hero-search,
  .hero-banner form[role="search"] { display: none !important;}
  .stock-table--cart .cart-prod { display: flex; align-items: center; gap: 10px; }
  .stock-table--cart .cart-thumb {
    width: 54px; height: 54px; object-fit: contain;
    border-radius: 10px; background: rgba(255,255,255,.75); padding: 6px;
    box-shadow: 0 6px 14px rgba(0,0,0,0.14);
  }
  .stock-table--cart .cart-name { font-weight: 800; color:#0d4423; }
  .table-summary {
    margin-top: 10px;
    background: rgba(255,255,255,0.16);
    border: 1px solid rgba(255,255,255,0.14);
    border-radius: 12px;
    padding: 10px 12px;
    box-shadow: 0 10px 20px rgba(0,0,0,0.18);
    backdrop-filter: blur(10px) saturate(120%);
    -webkit-backdrop-filter: blur(10px) saturate(120%);
  }
  .table-summary .summary-label { font-weight: 800; color:#333; margin-right: 8px; }
  .table-summary .summary-value { font-weight: 800; color:#159144; margin: 0 10px 0 0; }
  </style>
</head>
<body class="page-cart-details">
<%
  // Session guard
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");
  if (userName == null || password == null) {
    response.sendRedirect("login.jsp?message=Session Expired, Login Again!!");
    return;
  }
%>

<!-- Animated background layer (same vibe as shipped/unshipped) -->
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

<main class="stock-wrap">
  <div class="container">
    <header class="text-center">
      <h2 class="stock-title">Your Cart</h2>
    </header>

    <div class="table-glass">
      <div class="table-responsive">
        <!-- Reuse stock-table styles -->
        <table class="table table-hover table-sm stock-table stock-table--cart">
          <thead>
            <tr>
              <th style="min-width:220px;">Product</th>
              <th>Unit Price</th>
              <th class="text-center">Quantity</th>
              <th class="text-right">Subtotal</th>
              <th class="text-center">Action</th>
            </tr>
          </thead>
          <tbody id="cartBody">
            <%
              // Build the cart view from known, existing APIs
              ProductServiceImpl prodDao = new ProductServiceImpl();
              CartServiceImpl cartDao = new CartServiceImpl();

              List<ProductBean> all = prodDao.getAllProducts();
              double grandTotal = 0.0;
              int shown = 0;

              if (all != null) {
                for (ProductBean p : all) {
                  String pid = p.getProdId();
                  int qty = cartDao.getCartItemCount(userName, pid);
                  if (qty > 0) {
                    shown++;
                    double price = 0.0;
                    try { price = p.getProdPrice(); } catch (Exception e) {}
                    double sub = price * qty;
                    grandTotal += sub;
            %>
            <!-- Markup minimally enhanced to support in-place updates -->
            <tr class="cart-row"
                data-pid="<%=pid%>"
                data-uid="<%=userName%>"
                data-price="<%=String.format("%.2f", price)%>"
                data-qty="<%=qty%>">
              <td>
                <div class="cart-prod">
                  <img src="./ShowImage?pid=<%=pid%>" alt="<%=p.getProdName()%>" class="cart-thumb">
                  <div class="cart-meta">
                    <div class="cart-name"><%=p.getProdName()%></div>
                  </div>
                </div>
              </td>
              <td>Tk <span class="js-unit"><%=String.format("%.2f", price)%></span></td>
              <td class="text-center"><span class="js-qty"><%=qty%></span></td>
              <td class="text-right">Tk <span class="js-subtotal"><%=String.format("%.2f", sub)%></span></td>
              <td class="text-center">
                <!-- Keep your same endpoints; JS will prevent navigation and stay on this page -->
                <div class="btn-group btn-group-xs" role="group">
                  <a href="./AddtoCart?uid=<%=userName%>&pid=<%=pid%>&pqty=1" class="btn btn-success js-qty-plus">+1</a>
                  <a href="./AddtoCart?uid=<%=userName%>&pid=<%=pid%>&pqty=0" class="btn btn-danger js-remove">Remove</a>
                </div>
              </td>
            </tr>
            <%
                  }
                }
              }
              if (shown == 0) {
            %>
            <tr class="empty-row">
              <td colspan="5" class="text-center">Your cart is empty</td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>

      <!-- Summary bar (same glass feel) -->
      <div class="table-summary">
        <div class="row" style="margin:0;">
          <div class="col-xs-12 col-sm-6" style="padding:0 6px;">
            <a href="userHome.jsp" class="btn btn-default">Continue Shopping</a>
          </div>
          <div class="col-xs-12 col-sm-6 text-right" style="padding:0 6px;">
            <span class="summary-label">Total:</span>
            <span class="summary-value">Tk <span id="cartTotal" style="color:black;"><%=String.format("%.2f", grandTotal)%></span></span>
            <a href="payment.jsp" class="btn btn-success" id="btnProceedPayment" <%= (shown==0 ? "class=\"btn btn-success disabled\"" : "") %>>Proceed to payment</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</main>

<!-- Footer (unchanged) -->
<jsp:include page="footer.jsp" />

<!-- Navbar scroll state (same as shippedItems) -->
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

<!-- Stay on this page: intercept +1/Remove, call servlet via fetch, update UI -->
<script>
  function parseNum(x){ var n=parseFloat(String(x).replace(/[^\d.]/g,'')); return isNaN(n)?0:n; }

  // Navbar cart badge helpers (optional)
  function getBadge(){ return document.getElementById('cartCount'); }
  function getBadgeCount(){
    var b=getBadge(); if(!b) return 0;
    var v=parseInt(b.getAttribute('data-count')||b.textContent||'0',10);
    return isNaN(v)?0:v;
  }
  function setBadge(n){
    var b=getBadge(); if(!b) return;
    if(n<0) n=0;
    b.setAttribute('data-count', String(n));
    b.textContent = String(n);
  }
  function incBadge(d){ setBadge(getBadgeCount()+d); }

  function recalcRow(row){
    var qtyEl = row.querySelector('.js-qty');
    var subEl = row.querySelector('.js-subtotal');
    var unitEl = row.querySelector('.js-unit');

    var qty = parseInt(qtyEl.textContent, 10) || 0;
    var unit = parseNum(unitEl.textContent);
    var sub = unit * qty;
    subEl.textContent = sub.toFixed(2).replace(/\.00$/,'');
    row.dataset.qty = String(qty);
    return sub;
  }

  function recalcTotal(){
    var total = 0;
    document.querySelectorAll('tr.cart-row').forEach(function(row){
      total += parseNum(row.querySelector('.js-subtotal').textContent);
    });
    var t = document.getElementById('cartTotal');
    if (t) t.textContent = total.toFixed(2).replace(/\.00$/,'');
    // Disable proceed if empty
    var proceed = document.getElementById('btnProceedPayment');
    var hasRows = !!document.querySelector('tr.cart-row');
    if (proceed) {
      if (!hasRows) {
        proceed.classList.add('disabled');
        proceed.setAttribute('aria-disabled','true');
      } else {
        proceed.classList.remove('disabled');
        proceed.removeAttribute('aria-disabled');
      }
    }
  }

  document.addEventListener('click', async function(e){
    var link = e.target.closest('a.js-qty-plus, a.js-remove');
    if (!link) return;

    // Keep user on this page
    e.preventDefault();

    var row = link.closest('tr.cart-row');
    if (!row) return;

    // Call your existing endpoint; just avoid navigation
    var url = link.getAttribute('href');
    try {
      await fetch(url, { method:'POST', credentials:'same-origin', redirect:'manual' });
    } catch(err) {
      console.error('Cart update failed', err);
      return;
    }

    if (link.classList.contains('js-qty-plus')) {
      // Increase quantity by 1
      var qtyEl = row.querySelector('.js-qty');
      var curr = parseInt(qtyEl.textContent, 10) || 0;
      qtyEl.textContent = String(curr + 1);
      recalcRow(row);
      recalcTotal();
      incBadge(1); // optional navbar badge sync
    } else if (link.classList.contains('js-remove')) {
      // Remove the item completely
      var removedQty = parseInt(row.dataset.qty || '0', 10) || 0;
      row.parentNode.removeChild(row);
      // If list becomes empty, show the empty message row
      var body = document.getElementById('cartBody');
      if (body && !body.querySelector('.cart-row') && !body.querySelector('.empty-row')) {
        var tr = document.createElement('tr');
        tr.className = 'empty-row';
        tr.innerHTML = '<td colspan="5" class="text-center">Your cart is empty</td>';
        body.appendChild(tr);
      }
      recalcTotal();
      incBadge(-removedQty); // optional navbar badge sync
    }
  });

  // Initial normalize (in case)
  window.addEventListener('load', function(){
    document.querySelectorAll('tr.cart-row').forEach(recalcRow);
    recalcTotal();
  });
</script>
</body>
</html>