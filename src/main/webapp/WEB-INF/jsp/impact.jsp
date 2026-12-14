<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<layout:page pageTitle="Impact dashboard"
             description="Recorded Chesapeake Bay cleanup and community impact."
             activeNav="impact">
  <section class="c-screen c-screen--impact" data-hero>
    <div class="c-container c-screen__grid">
      <div class="c-screen__copy">
        <h1>Impact you can see.</h1>
        <p class="c-screen__sub">Recorded cleanup and conservation facts from dated project ledger entries.</p>
        <div class="c-actions">
          <a class="c-button c-button--primary" href="#ledger">Explore the data</a>
        </div>
        <c:choose>
          <c:when test="${impactUnavailable}">
            <p class="c-status" role="status">Impact records are temporarily unavailable. Please try again later.</p>
          </c:when>
          <c:when test="${empty impactMetrics}">
            <p class="c-status">No impact facts have been published yet.</p>
          </c:when>
          <c:otherwise>
            <ul class="c-stats" data-stagger>
              <c:forEach var="metric" items="${impactMetrics}" varStatus="status" begin="0" end="2">
                <li class="c-stat" data-reveal>
                  <span class="c-stat__bg c-stat__bg--${status.index == 0 ? 'oyster' : status.index == 1 ? 'marsh' : 'water'}" aria-hidden="true"></span>
                  <strong data-count><c:out value="${metric.value}" /></strong>
                  <span><c:out value="${metric.unit}" /> <c:out value="${metric.label}" /></span>
                  <em>Latest record: <c:out value="${metric.lastFactOn}" /></em>
                </li>
              </c:forEach>
            </ul>
          </c:otherwise>
        </c:choose>
      </div>
      <figure class="c-photo-card">
        <div class="c-scene c-scene--reef" aria-hidden="true">
          <span class="c-scene__light"></span>
          <span class="c-scene__land"></span>
          <span class="c-scene__water"></span>
          <svg class="c-scene__heron" viewBox="0 0 64 96" focusable="false">
            <path class="c-heron-legs" d="M26 62 L25 91 M35 63 L37 91" />
            <path class="c-heron-fill" d="M6 58 C10 50 22 46 34 50 C43 53 45 60 38 65 C28 70 12 66 6 58 Z" />
            <path class="c-heron-neck" d="M34 52 C36 43 30 37 34 30 C37 25 43 23 47 26" />
            <circle class="c-heron-fill" cx="48" cy="25" r="3.4" />
            <path class="c-heron-fill" d="M50 23.6 L62 25.6 L50 27.6 Z" />
            <path class="c-heron-legs" d="M46 21 L41 17" />
          </svg>
          <span class="c-scene__grain"></span>
        </div>
      </figure>
    </div>
  </section>

  <section class="c-screen-ledger" id="ledger" aria-labelledby="ledger-title">
    <div class="c-container">
      <div class="c-section-head" data-reveal>
        <h2 id="ledger-title">The project ledger</h2>
        <p>Figures come from dated records entered in the project ledger. They have not been independently verified.</p>
      </div>
      <c:choose>
        <c:when test="${impactUnavailable}">
          <p class="c-status" role="status">Impact records are temporarily unavailable. Please try again later.</p>
        </c:when>
        <c:when test="${empty impactMetrics}">
          <p class="c-status">No impact facts have been published yet.</p>
        </c:when>
        <c:otherwise>
          <c:forEach var="category" items="${impactCategories}">
            <section aria-label="${category} impact" data-reveal>
              <h3><c:out value="${category == 'cleanup' ? 'Cleanup' : category == 'conservation' ? 'Conservation' : 'Community'}" /></h3>
              <ul class="c-data-list" data-stagger>
                <c:forEach var="metric" items="${impactMetrics}">
                  <c:if test="${metric.category == category}">
                    <li data-reveal>
                      <h4><c:out value="${metric.label}" /></h4>
                      <p><strong data-count><c:out value="${metric.value}" /></strong> <c:out value="${metric.unit}" /></p>
                      <p>Latest record: <c:out value="${metric.lastFactOn}" /></p>
                    </li>
                  </c:if>
                </c:forEach>
              </ul>
            </section>
          </c:forEach>
        </c:otherwise>
      </c:choose>
      <p>Data is recorded per activity and summarized by the metric definitions in the project database. No estimates are substituted for missing records.</p>
      <p><a href="${pageContext.request.contextPath}/">Back to Home</a></p>
    </div>
  </section>
</layout:page>
