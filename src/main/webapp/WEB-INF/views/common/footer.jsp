  </main> <!-- Closing main -->

  <footer class="bloodify-footer text-center p-3">
    <p class="mb-0">@ 2025 LifeLinks. All Rights Reserved.</p>
  </footer>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    window.addEventListener("DOMContentLoaded", () => {
      const toast = document.getElementById("toastMessage");
      if (toast) {
        setTimeout(() => {
          // fade out smoothly
          toast.style.transition = "opacity 0.5s";
          toast.style.opacity = "0";
          setTimeout(() => toast.remove(), 500); // remove from DOM after fade
        }, 3000); // hides after 3 sec
      }
    });
  </script>

</body>
</html>
