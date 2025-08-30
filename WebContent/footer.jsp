<!-- Footer / Contact Section (Fragment) -->
<div class="container-fluid footer-section">
  <div class="container">
    <h3 class="text-center">Contact</h3>
    <p class="text-center"><em>We are here to support you!</em></p>

    <div class="row test">
      <div class="col-md-4">
        <p>Send us your concern.</p>
        <p><span class="glyphicon glyphicon-map-marker"></span> DIU Shopping Mart</p>
        <p><span class="glyphicon glyphicon-phone"></span> Phone: +01617810036</p>
        <p><span class="glyphicon glyphicon-envelope"></span> Email: arifhossain1572@gmail.com</p>
        <p><span class="glyphicon glyphicon-copyright-mark"></span> rafioarif-2025</p>
      </div>

      <div class="col-md-8">
        <div id="footerMessage" style="display:none; color: green; font-weight:bold; text-align:center;"></div>

        <form id="footerContactForm" action="#" method="post" novalidate>
          <div class="row">
            <div class="col-sm-6 form-group">
              <input class="form-control" id="name" name="name" placeholder="Name" type="text" required>
            </div>
            <div class="col-sm-6 form-group">
              <input class="form-control" id="email" name="email" placeholder="Email" type="email" required>
            </div>
          </div>

          <textarea class="form-control" id="comments" name="comments" placeholder="Comment" rows="5" required></textarea>

          <div class="row">
            <div class="col-md-12 form-group">
              <button class="btn pull-right" type="submit">Send</button>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<script>
// Safe binding
(function () {
  var form = document.getElementById('footerContactForm');
  var msg  = document.getElementById('footerMessage');
  if (!form || !msg) return;
  form.addEventListener('submit', function (e) {
    e.preventDefault();
    msg.style.display = 'block';
    msg.innerText = 'Message sent successfully!';
    form.reset();
  });
})();
</script>