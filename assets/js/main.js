document.addEventListener('DOMContentLoaded', () => {
  const toggler = document.querySelector('.navbar-toggler');
  const collapse = document.getElementById('leemMainNav');

  if (toggler && collapse) {
    collapse.addEventListener('hidden.bs.collapse', () => {
      toggler.setAttribute('aria-expanded', 'false');
    });
    collapse.addEventListener('shown.bs.collapse', () => {
      toggler.setAttribute('aria-expanded', 'true');
    });
  }

  // Keep --header-h in sync with the real header height so the cover hero
  // fills exactly the first screen (the CSS value is only a fallback estimate).
  // Measured while the mobile menu is closed, so an open menu never resizes the hero.
  const header = document.querySelector('.site-header');

  if (header) {
    const syncHeaderHeight = () => {
      if (collapse && collapse.classList.contains('show')) return;
      document.documentElement.style.setProperty('--header-h', `${header.offsetHeight}px`);
    };

    syncHeaderHeight();
    window.addEventListener('load', syncHeaderHeight);
    window.addEventListener('resize', syncHeaderHeight);

    if (document.fonts && document.fonts.ready) {
      document.fonts.ready.then(syncHeaderHeight);
    }
  }
});
