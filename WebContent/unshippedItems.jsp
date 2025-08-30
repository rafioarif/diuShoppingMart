<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.diu.service.impl.*,com.diu.beans.*,com.diu.service.*,java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Unshipped Orders</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=2">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin-stock.css?v=3"><!-- glass table styles -->
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">

  <!-- Ultra-strong CSS: এই পেজে যেকোনো সার্চ UI লুকানো হবে -->
  <style>
    body.page-admin-unshipped .home-hero form,
    body.page-admin-unshipped .hero form,
    body.page-admin-unshipped .home-hero .search,
    body.page-admin-unshipped .hero .search,
    body.page-admin-unshipped .searchbar,
    body.page-admin-unshipped form[role="search"],
    body.page-admin-unshipped [role="search"],
    body.page-admin-unshipped input[type="search"],
    body.page-admin-unshipped input[placeholder*="Search" i],
    body.page-admin-unshipped [class*="search" i],
    body.page-admin-unshipped [id*="search" i] {
      display: none !important;
      visibility: hidden !important;
      height: 0 !important;
      margin: 0 !important;
      padding: 0 !important;
      border: 0 !important;
    }
    body.page-admin-unshipped .home-hero,
    body.page-admin-unshipped .hero { padding-bottom: 12px; }
  </style>

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body class="page-admin-unshipped">
<%
  /* Checking the user credentials */
  String userType = (String) session.getAttribute("usertype");
  String userName = (String) session.getAttribute("username");
  String password = (String) session.getAttribute("password");

  if (userType == null || !"admin".equals(userType)) {
    response.sendRedirect("loginFirst.jsp");
    return;
  }
  if (userName == null || password == null) {
    response.sendRedirect("loginFirst.jsp");
    return;
  }
%>

<!-- Animated background layer (index-like) -->
<div class="bg-anim" aria-hidden="true">
  <span class="layer p2 l1"><span class="blob b1"></span></span>
  <span class="layer p4 l2"><span class="blob b2"></span></span>
  <span class="layer p3 l3"><span class="blob b3"></span></span>
  <span class="layer p6 l4"><span class="blob b4"></span></span>
  <span class="layer p5 l5"><span class="blob b5"></span></span>
  <span class="layer p7 l6"><span class="blob b6"></span></span>
</div>

<%
  // Keep hero title visible, hide only search
  request.setAttribute("hideSearch", true);
%>

<!-- Header (unchanged) -->
<jsp:include page="header.jsp" />

<main class="stock-wrap">
  <div class="container">
    <header class="text-center">
      <h2 class="stock-title">Unshipped Orders</h2>
    </header>

    <div class="table-glass">
      <div class="table-responsive">
        <!-- Purple header variant -->
        <table class="table table-hover table-sm stock-table stock-table--unshipped">
          <thead>
            <tr>
              <th>TransactionId</th>
              <th>ProductId</th>
              <th>User Email Id</th>
              <th>Address</th>
              <th>Quantity</th>
              <th>Status</th>
              <th class="text-center">Action</th>
            </tr>
          </thead>
          <tbody>
            <%
              OrderServiceImpl orderdao = new OrderServiceImpl();
              List<OrderBean> orders = orderdao.getAllOrders();
              int count = 0;
              if (orders != null) {
                for (OrderBean order : orders) {
                  String transId = order.getTransactionId();
                  String prodId = order.getProductId();
                  int quantity = order.getQuantity();
                  int shipped = order.getShipped();
                  if (shipped == 0) {
                    count++;
                    String userId  = new TransServiceImpl().getUserId(transId);
                    String userAddr = new UserServiceImpl().getUserAddr(userId);
            %>
            <tr>
              <td><%=transId%></td>
              <td><a href="./updateProduct.jsp?prodid=<%=prodId%>"><%=prodId%></a></td>
              <td><%=userId%></td>
              <td><%=userAddr%></td>
              <td><%=quantity%></td>
              <td class="text-warning" style="font-weight:700;">READY_TO_SHIP</td>
              <td class="action-col text-center">
                <a
                  href="ShipmentServlet?orderid=<%=order.getTransactionId()%>&amount=<%=order.getAmount()%>&userid=<%=userId%>&prodid=<%=order.getProductId()%>"
                  class="btn btn-success btn-xs">SHIP NOW</a>
              </td>
            </tr>
            <%
                  } // end if unshipped
                }   // end for
              }     // end if orders
              if (count == 0) {
            %>
            <tr class="empty-row">
              <td colspan="7" class="text-center">No Items Available</td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</main>

<!-- Footer (unchanged) -->
<jsp:include page="footer.jsp" />

<!-- Fallback JS: যেকোনো সার্চ UI থাকলে closest form/র‍্যাপার hide -->
<script>
  (function(){
    var sels = [
      '.home-hero form', '.hero form', '.searchbar', '.search', 'form[role="search"]',
      '#searchForm', '#search', '#searchbar', '.search-box', '#search-box', 'input[type="search"]', 'input[placeholder*="Search"]'
    ].join(', ');
    var nodes = document.querySelectorAll(sels);
    for (var i=0; i<nodes.length; i++) {
      var el = nodes[i];
      var wrap = el.closest('form') || el.closest('.home-hero, .hero, .searchbar, .search') || el;
      wrap.style.display = 'none';
      wrap.style.visibility = 'hidden';
      wrap.style.height = 0;
      wrap.style.margin = 0;
      wrap.style.padding = 0;
      wrap.style.border = 0;
    }
  })();
</script>

<!-- Navbar scroll state (unchanged) -->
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
</body>
</html>