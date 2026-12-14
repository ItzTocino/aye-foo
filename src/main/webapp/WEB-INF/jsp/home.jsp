<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<layout:page pageTitle="Cleanups on the Chesapeake Bay" description="Find Chesapeake Bay cleanup opportunities, published project records, and ways to take part." activeNav="home">
  <section class="c-screen c-screen--home" data-hero aria-labelledby="home-title">
    <div class="c-scene c-scene--beach" aria-hidden="true">
      <span class="c-scene__light"></span>
      <span class="c-scene__water"></span>
      <span class="c-scene__land"></span>
      <span class="c-scene__grain"></span>
    </div>
    <div class="c-container c-screen__inner">
      <h1 class="c-screen__title" id="home-title">Every cleanup counts.</h1>
      <p class="c-screen__sub">Find a shoreline that needs you.</p>
      <div class="c-actions">
        <a class="c-button c-button--primary" href="${pageContext.request.contextPath}/get-involved">Browse events</a>
      </div>
    </div>
  </section>

  <div class="c-marquee" aria-hidden="true">
    <div class="c-marquee__track">
      <div class="c-marquee__row">
        <span>Shoreline cleanups</span>
        <span>River health</span>
        <span>Published records only</span>
        <span>Chesapeake watershed</span>
      </div>
      <div class="c-marquee__row">
        <span>Shoreline cleanups</span>
        <span>River health</span>
        <span>Published records only</span>
        <span>Chesapeake watershed</span>
      </div>
    </div>
  </div>

  <section class="c-page-section" aria-labelledby="work-title">
    <div class="c-container">
      <div class="c-section-head" data-reveal>
        <h2 id="work-title">Start with a shoreline.</h2>
        <p>Rivers and creeks connect neighborhoods to the Bay. Find local cleanup opportunities and learn about the conservation projects.</p>
      </div>
      <div class="c-editorial-list c-editorial-list--split" data-stagger>
        <article data-reveal><h3>Find a published cleanup</h3><div><p>See confirmed dates, meeting locations, and current availability before planning a visit.</p><a href="${pageContext.request.contextPath}/get-involved#calendar">Upcoming events</a></div></article>
        <article data-reveal><h3>Explore local initiatives</h3><div><p>Read the project descriptions and their publication status, including conservation and community education work.</p><a href="${pageContext.request.contextPath}/initiatives">Initiatives and partners</a></div></article>
        <article data-reveal><h3>Check the recorded results</h3><div><p>Impact facts are dated ledger entries. Missing facts remain unpublished and recorded totals are not independent verification.</p><a href="${pageContext.request.contextPath}/impact">Impact dashboard</a></div></article>
      </div>
    </div>
  </section>

  <section class="c-tide" data-tide aria-labelledby="tide-title">
    <div class="c-tide__sticky">
      <div class="c-tide__atmos" aria-hidden="true">
        <span class="c-tide__ring"></span>
        <span class="c-tide__band"></span>
      </div>
      <div class="c-container c-tide__inner">
        <div>
          <h2 class="c-tide__title" id="tide-title">Water<br>connects<br><em>everything.</em></h2>
        </div>
        <div class="c-tide__steps">
          <p>Rivers and creeks connect neighborhoods to the Bay.</p>
          <p>Trash and pollution do not stop at town boundaries.</p>
          <p>Local cleanup efforts matter.</p>
        </div>
      </div>
    </div>
  </section>

  <section class="c-page-section c-section--sand" aria-labelledby="home-impact-title">
    <div class="c-container">
      <div class="c-section-head" data-reveal>
        <h2 id="home-impact-title">What the project records show</h2>
        <p>These figures come from the project ledger and have not been independently verified.</p>
      </div>
      <c:choose>
        <c:when test="${impactUnavailable}"><p class="c-status" role="status" data-reveal>Impact figures are temporarily unavailable.</p></c:when>
        <c:when test="${empty featuredImpact}"><p class="c-status" data-reveal>No featured impact facts have been published yet.</p></c:when>
        <c:otherwise>
          <ul class="c-data-list" data-stagger>
            <c:forEach var="metric" items="${featuredImpact}">
              <li data-reveal>
                <h3><c:out value="${metric.label}" /></h3>
                <p><strong data-count><c:out value="${metric.value}" /></strong> <c:out value="${metric.unit}" /></p>
                <p>Latest record: <c:out value="${metric.lastFactOn}" /></p>
              </li>
            </c:forEach>
          </ul>
        </c:otherwise>
      </c:choose>
      <a class="c-simple-cta" href="${pageContext.request.contextPath}/impact">View all recorded impact</a>
    </div>
  </section>

  <section class="c-page-section" aria-labelledby="home-partners-title">
    <div class="c-container c-prose-grid">
      <div data-reveal>
        <h2 id="home-partners-title">Who is working alongside the project?</h2>
        <p>Partner profiles are displayed only after their details have been confirmed.</p>
        <c:choose>
          <c:when test="${partnersUnavailable}"><p class="c-status" role="status">Partner listings are temporarily unavailable.</p></c:when>
          <c:when test="${empty partners}"><p class="c-status">No partner profiles have been confirmed for publication yet.</p></c:when>
          <c:otherwise><ul class="c-editorial-list c-editorial-list--names"><c:forEach var="partner" items="${partners}"><li><strong><c:out value="${partner.name}" /></strong></li></c:forEach></ul></c:otherwise>
        </c:choose>
        <a href="${pageContext.request.contextPath}/initiatives#partners">Partner profiles</a>
      </div>
      <aside data-reveal data-reveal-delay="120">
        <h2>Take part</h2>
        <p>Look through published events before making travel plans. Online donations are not open yet.</p>
        <p><a href="${pageContext.request.contextPath}/get-involved">Ways to participate</a></p>
        <p><a href="${pageContext.request.contextPath}/donate">Donation status</a></p>
      </aside>
    </div>
  </section>
</layout:page>
