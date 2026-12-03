/*
 * Small enhancements for the native <details> navigation dropdown.
 * Without JavaScript the dropdown still opens and closes by clicking "More".
 */
(() => {
  const dropdowns = document.querySelectorAll('.site-nav-dropdown');
  if (!dropdowns.length) return;

  document.addEventListener('click', (event) => {
    dropdowns.forEach((dropdown) => {
      if (dropdown.open && !dropdown.contains(event.target)) {
        dropdown.open = false;
      }
    });
  });

  document.addEventListener('keydown', (event) => {
    if (event.key !== 'Escape') return;

    dropdowns.forEach((dropdown) => {
      if (!dropdown.open) return;
      dropdown.open = false;
      dropdown.querySelector('summary')?.focus();
    });
  });
})();
