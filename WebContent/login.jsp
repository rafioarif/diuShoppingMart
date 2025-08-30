<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Login | DIU Shopping Mart</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Sora:wght@700;800&display=swap" rel="stylesheet">

  <!-- CSS: Bootstrap → changes → header-navbar → login → footer -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/changes.css?v=6">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/header-navbar.css?v=3">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/login.css?v=7">
  <link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css?v=1">

  <!-- JS -->
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
</head>
<body>

  <!-- Animated Background -->
  <div class="bg-anim" aria-hidden="true">
    <span class="layer p2 l1"><span class="blob b1"></span></span>
    <span class="layer p4 l2"><span class="blob b2"></span></span>
    <span class="layer p3 l3"><span class="blob b3"></span></span>
    <span class="layer p6 l4"><span class="blob b4"></span></span>
    <span class="layer p5 l5"><span class="blob b5"></span></span>
    <span class="layer p7 l6"><span class="blob b6"></span></span>
  </div>

  <%-- Hide hero/search on Login page --%>
  <% request.setAttribute("hideHero", true); %>
  <jsp:include page="header.jsp" />

  <%
    String message = request.getParameter("message");
  %>

  <main class="auth-wrap">
    <section class="auth-card" role="region" aria-label="Sign in form">
      <header class="auth-head">
        <h1 class="auth-title">Welcome back</h1>
        <p class="auth-subtitle">Sign in to your account</p>
      </header>

      <% if (message != null) { %>
        <div id="loginMessage" class="auth-msg" role="alert"><%=message%></div>
      <% } %>

      <form class="auth-form" action="./LoginSrv" method="post" novalidate>
        <div class="form-group">
          <label for="username" class="control-label">Email / Username</label>
          <input id="username" name="username" type="email" class="form-control"
                 placeholder="example@domain.com" required autocomplete="username">
        </div>

        <div class="form-group">
          <label for="password" class="control-label">Password</label>
          <input id="password" name="password" type="password" class="form-control"
                 placeholder="********" required autocomplete="current-password">
        </div>

        <!-- Custom select-like dropdown for usertype -->
        <div class="form-group">
          <label for="userroleBtn" class="control-label">Login as</label>
          <div class="dropdown select-like">
            <!-- Hidden field actually submitted -->
            <input type="hidden" name="usertype" id="usertypeInput" value="customer">
            <button id="userroleBtn"
                    class="btn select-toggle dropdown-toggle"
                    type="button"
                    data-toggle="dropdown"
                    aria-haspopup="listbox"
                    aria-expanded="false">
              <span id="usertypeLabel">CUSTOMER</span>
              <span class="caret" aria-hidden="true"></span>
            </button>
            <ul class="dropdown-menu select-menu" role="listbox" aria-labelledby="userroleBtn">
              <li role="option" aria-selected="true"><a href="#" data-value="customer">CUSTOMER</a></li>
              <li role="option"><a href="#" data-value="admin">ADMIN</a></li>
            </ul>
          </div>
        </div>

        <div class="auth-extra">
          <label class="remember">
            <input type="checkbox" name="remember" value="1"> Remember me
          </label>
          <a class="link-muted" href="#" onclick="alert('Please contact admin.'); return false;">Forgot password?</a>
        </div>

        <button type="submit" class="btn btn-auth">Sign in</button>

        <p class="auth-foot">
          New here? <a href="register.jsp">Create an account</a>
        </p>
      </form>
    </section>
  </main>

  <!-- Diagonal beams: start under the form corners and extend to footer corners -->
  <div class="beam beam-left" aria-hidden="true"></div>
  <div class="beam beam-right" aria-hidden="true"></div>

  <jsp:include page="footer.jsp" />

  <!-- Parallax + navbar state -->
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

    // Corner beams geometry (from card bottom corners to viewport bottom corners)
    (function() {
      var card, leftBeam, rightBeam;
      function cache() {
        card = document.querySelector('.auth-card');
        leftBeam = document.querySelector('.beam-left');
        rightBeam = document.querySelector('.beam-right');
      }
      function updateBeams() {
        if (!card || !leftBeam || !rightBeam) return;
        var r = card.getBoundingClientRect();
        var vw = window.innerWidth, vh = window.innerHeight;

        var startBL = { x: r.left,  y: r.bottom };
        var startBR = { x: r.right, y: r.bottom };
        var endBL = { x: 0,  y: vh };
        var endBR = { x: vw, y: vh };

        var dxL = endBL.x - startBL.x, dyL = endBL.y - startBL.y;
        var lenL = Math.sqrt(dxL*dxL + dyL*dyL);
        var angL = Math.atan2(dyL, dxL);

        var dxR = endBR.x - startBR.x, dyR = endBR.y - startBR.y;
        var lenR = Math.sqrt(dxR*dxR + dyR*dyR);
        var angR = Math.atan2(dyR, dxR);

        leftBeam.style.left = startBL.x + 'px';
        leftBeam.style.top  = startBL.y + 'px';
        leftBeam.style.width = lenL + 'px';
        leftBeam.style.transform = 'rotate(' + angL + 'rad)';

        rightBeam.style.left = startBR.x + 'px';
        rightBeam.style.top  = startBR.y + 'px';
        rightBeam.style.width = lenR + 'px';
        rightBeam.style.transform = 'rotate(' + angR + 'rad)';
      }
      function init() { cache(); updateBeams(); }
      window.addEventListener('resize', updateBeams);
      window.addEventListener('scroll', updateBeams, { passive: true });
      window.addEventListener('DOMContentLoaded', init);
      window.addEventListener('load', updateBeams);
    })();

    // Select-like dropdown binding for usertype
    (function(){
      function setUserType(val, label){
        $('#usertypeInput').val(val);
        $('#usertypeLabel').text(label);
        $('.select-menu li').removeClass('active').attr('aria-selected','false');
        $('.select-menu [data-value="'+val+'"]').parent().addClass('active').attr('aria-selected','true');
      }
      $('.select-menu [data-value]').on('click', function(e){
        e.preventDefault();
        var val = $(this).data('value');
        var label = $(this).text().trim();
        setUserType(val, label);
      });
      // default
      setUserType($('#usertypeInput').val(), $('#usertypeLabel').text());
    })();
  </script>

</body>
</html>