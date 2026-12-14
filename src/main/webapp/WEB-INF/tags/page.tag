<%@ tag pageEncoding="UTF-8" trimDirectiveWhitespaces="true" %>
<%@ attribute name="pageTitle" required="true" %>
<%@ attribute name="description" required="true" %>
<%@ attribute name="activeNav" required="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${pageTitle} - SaveOurWorld</title>
  <meta name="description" content="${description}">
  <meta name="color-scheme" content="dark">
  <meta property="og:type" content="website">
  <meta property="og:site_name" content="SaveOurWorld">
  <meta property="og:title" content="${pageTitle} - SaveOurWorld">
  <meta property="og:description" content="${description}">
  <meta name="theme-color" content="#07090A">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/tokens.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/base.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/components.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/screens.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/motion.css">
  <link rel="icon" type="image/svg+xml" href="${pageContext.request.contextPath}/favicon.svg">
  <script src="${pageContext.request.contextPath}/js/site.js" defer></script>
</head>
<body data-page="${activeNav}">
<a class="c-skip-link" href="#main">Skip to content</a>
<div class="c-progress" aria-hidden="true"><span data-progress></span></div>

<header class="c-header">
  <div class="c-container c-header__inner">
    <a class="c-header__brand" href="${pageContext.request.contextPath}/">SaveOurWorld</a>
    <nav class="c-nav" aria-label="Main">
      <a class="c-nav__link ${activeNav == 'about' ? 'is-active' : ''}"
         href="${pageContext.request.contextPath}/about"
         aria-current="${activeNav == 'about' ? 'page' : 'false'}">About</a>
      <a class="c-nav__link ${activeNav == 'get-involved' ? 'is-active' : ''}"
         href="${pageContext.request.contextPath}/get-involved"
         aria-current="${activeNav == 'get-involved' ? 'page' : 'false'}">Events</a>
      <a class="c-nav__link ${activeNav == 'impact' ? 'is-active' : ''}"
         href="${pageContext.request.contextPath}/impact"
         aria-current="${activeNav == 'impact' ? 'page' : 'false'}">Impact</a>
      <a class="c-nav__link ${activeNav == 'initiatives' ? 'is-active' : ''}"
         href="${pageContext.request.contextPath}/initiatives"
         aria-current="${activeNav == 'initiatives' ? 'page' : 'false'}">Stories</a>
    </nav>
    <div class="c-header__actions">
      <a class="c-button c-button--primary" href="${pageContext.request.contextPath}/donate" aria-current="${activeNav == 'donate' ? 'page' : 'false'}">Donate</a>
      <button class="c-menu-toggle" type="button" aria-expanded="false" aria-controls="site-menu" data-menu-open>
        <span class="c-menu-toggle__label">Menu</span>
        <span class="c-menu-toggle__icon" aria-hidden="true"><span></span><span></span></span>
      </button>
    </div>
  </div>
</header>

<dialog class="c-menu" id="site-menu" aria-label="Site menu" tabindex="-1" data-menu>
  <div class="c-container c-menu__inner">
    <div class="c-menu__head">
      <span class="c-menu__brand">SaveOurWorld</span>
      <button class="c-menu__close" type="button" data-menu-close aria-label="Close menu">Close</button>
    </div>
    <nav class="c-menu__nav" aria-label="Site menu">
      <a class="c-menu__link ${activeNav == 'about' ? 'is-active' : ''}" href="${pageContext.request.contextPath}/about" aria-current="${activeNav == 'about' ? 'page' : 'false'}">About</a>
      <a class="c-menu__link ${activeNav == 'get-involved' ? 'is-active' : ''}" href="${pageContext.request.contextPath}/get-involved" aria-current="${activeNav == 'get-involved' ? 'page' : 'false'}">Events</a>
      <a class="c-menu__link ${activeNav == 'impact' ? 'is-active' : ''}" href="${pageContext.request.contextPath}/impact" aria-current="${activeNav == 'impact' ? 'page' : 'false'}">Impact</a>
      <a class="c-menu__link ${activeNav == 'initiatives' ? 'is-active' : ''}" href="${pageContext.request.contextPath}/initiatives" aria-current="${activeNav == 'initiatives' ? 'page' : 'false'}">Stories</a>
      <a class="c-menu__link ${activeNav == 'contact' ? 'is-active' : ''}" href="${pageContext.request.contextPath}/contact" aria-current="${activeNav == 'contact' ? 'page' : 'false'}">Contact</a>
    </nav>
    <div class="c-menu__meta">
      <span>Shoreline and river cleanups around the Chesapeake Bay.</span>
      <a href="${pageContext.request.contextPath}/donate">Donation status</a>
      <a href="${pageContext.request.contextPath}/contact">Contact us</a>
    </div>
  </div>
</dialog>

<main id="main" tabindex="-1">
  <jsp:doBody/>
</main>

<footer class="c-footer">
  <div class="c-container c-footer__inner">
    <div class="c-footer__brand">
      <p class="c-footer__name">SaveOurWorld</p>
      <p>Shoreline and river cleanups around the Chesapeake Bay.</p>
    </div>
    <nav class="c-footer__nav" aria-label="Footer">
      <a href="${pageContext.request.contextPath}/about">About</a>
      <a href="${pageContext.request.contextPath}/get-involved">Events</a>
      <a href="${pageContext.request.contextPath}/impact">Impact dashboard</a>
      <a href="${pageContext.request.contextPath}/initiatives">Stories</a>
      <a href="${pageContext.request.contextPath}/contact">Contact</a>
      <a href="${pageContext.request.contextPath}/donate">Donate</a>
    </nav>
    <div class="c-footer__contact">
      <p>Questions, partnerships, press</p>
      <a href="${pageContext.request.contextPath}/contact">Contact us</a>
      <a href="${pageContext.request.contextPath}/impact">Recorded impact</a>
    </div>
  </div>
  <div class="c-container c-footer__legal">
    <p>SaveOurWorld · Chesapeake Bay</p>
  </div>
</footer>

</body>
</html>
