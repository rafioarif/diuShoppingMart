<%
  // Session values
  String userType = (String) session.getAttribute("usertype"); // null | "customer" | "admin"
  String username = (String) session.getAttribute("username");

  // Hero visibility flag: if hideHero == true => do NOT render hero/search
  Boolean hideHero = (Boolean) request.getAttribute("hideHero");
  boolean showHero = (hideHero == null || !hideHero.booleanValue());
%>

<!-- Top Navigation -->
<nav class="navbar navbar-default navbar-fixed-top" role="navigation" aria-label="Main">
  <div class="container-fluid">
    <div class="navbar-header">
      <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar" aria-label="Toggle navigation">
        <span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span>
      </button>

      <!-- Brand: logo + text (left inside navbar) -->
      <a class="navbar-brand" href="<%= (userType == null) ? "index.jsp" : ("customer".equalsIgnoreCase(userType) ? "userHome.jsp" : "adminViewProduct.jsp") %>">
        <img class="brand-logo" src="<%=request.getContextPath()%>/images/logo.png" alt="Shopping Mart" height="38">
        <span class="brand-name">Shopping Mart</span>
      </a>
    </div>

    <div class="collapse navbar-collapse" id="myNavbar">
      <ul class="nav navbar-nav navbar-right">
        <% if (userType == null) { %>
          <li><a href="login.jsp">Login</a></li>
          <li><a href="register.jsp">Register</a></li>
          <li><a href="index.jsp">Products</a></li>
          <li class="dropdown">
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">Category <span class="caret"></span></a>
            <ul class="dropdown-menu">
              <li><a href="index.jsp?type=mobile">Mobiles</a></li>
              <li><a href="index.jsp?type=tv">TVs</a></li>
              <li><a href="index.jsp?type=laptop">Laptops</a></li>
              <li><a href="index.jsp?type=camera">Camera</a></li>
              <li><a href="index.jsp?type=speaker">Speakers</a></li>
              <li><a href="index.jsp?type=tablet">Tablets</a></li>
            </ul>
          </li>

        <% } else if ("customer".equalsIgnoreCase(userType)) { %>
          <li><a href="userHome.jsp"><span class="glyphicon glyphicon-home"></span> Products</a></li>
          <li class="dropdown">
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">Category <span class="caret"></span></a>
            <ul class="dropdown-menu">
              <li><a href="userHome.jsp?type=mobile">Mobiles</a></li>
              <li><a href="userHome.jsp?type=tv">TV</a></li>
              <li><a href="userHome.jsp?type=laptop">Laptops</a></li>
              <li><a href="userHome.jsp?type=camera">Camera</a></li>
              <li><a href="userHome.jsp?type=speaker">Speakers</a></li>
              <li><a href="userHome.jsp?type=tablet">Tablets</a></li>
            </ul>
          </li>
          <%
            int notf = 0;
            try {
              notf = new com.diu.service.impl.CartServiceImpl().getCartCount(username);
            } catch (Exception e) { notf = 0; }
          %>
          <!-- Unified cart link: always visible with a badge -->
          <li>
            <a href="cartDetails.jsp" id="cartLink" class="cart-link">
              <span class="glyphicon glyphicon-shopping-cart"></span>
              <span class="cart-text">Cart</span>
              <span id="cartCount" class="badge cart-badge" data-count="<%=notf%>"><%=notf%></span>
            </a>
          </li>

          <li><a href="orderDetails.jsp">Orders</a></li>
          <li><a href="userProfile.jsp">Profile</a></li>
          <li><a href="./LogoutSrv">Logout</a></li>

        <% } else { %>
          <li><a href="adminViewProduct.jsp">Products</a></li>
          <li class="dropdown">
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">Category <span class="caret"></span></a>
            <ul class="dropdown-menu">
              <li><a href="adminViewProduct.jsp?type=mobile">Mobiles</a></li>
              <li><a href="adminViewProduct.jsp?type=tv">Tvs</a></li>
              <li><a href="adminViewProduct.jsp?type=laptop">Laptops</a></li>
              <li><a href="adminViewProduct.jsp?type=camera">Camera</a></li>
              <li><a href="adminViewProduct.jsp?type=speaker">Speakers</a></li>
              <li><a href="adminViewProduct.jsp?type=tablet">Tablets</a></li>
            </ul>
          </li>
          <li><a href="adminStock.jsp">Stock</a></li>
          <li><a href="shippedItems.jsp">Shipped</a></li>
          <li><a href="unshippedItems.jsp">Orders</a></li>
          <li class="dropdown">
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">Update Items <span class="caret"></span></a>
            <ul class="dropdown-menu">
              <li><a href="addProduct.jsp">Add Product</a></li>
              <li><a href="removeProduct.jsp">Remove Product</a></li>
              <li><a href="updateProductById.jsp">Update Product</a></li>
            </ul>
          </li>
          <li><a href="./LogoutSrv">Logout</a></li>
        <% } %>
      </ul>
    </div>
  </div>
</nav>

<% if (showHero) { %>
<!-- Hero / Company Header (only shows when hideHero != true) -->
<section class="hero-banner text-center">
  <div class="container">
    <h2 class="hero-title">DIU Shopping Mart</h2>
    <h6 class="hero-subtitle">We provide services near to DIU campus area!</h6>

    <form class="form-inline hero-search" action="index.jsp" method="get" role="search" autocomplete="off">
      <div class="input-group">
        <input type="text" class="form-control" size="50" name="search" placeholder="Search Items" required>
        <span class="input-group-btn">
          <button type="submit" class="btn btn-danger btn-search">Search</button>
        </span>
      </div>
    </form>

    <p id="message" class="hero-message"></p>
  </div>
</section>
<% } %>