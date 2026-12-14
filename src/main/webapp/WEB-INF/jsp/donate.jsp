<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<layout:page pageTitle="Donate"
             description="Support shoreline and river cleanups around the Chesapeake Bay."
             activeNav="donate">
  <section class="c-screen c-screen--donate" data-hero>
    <div class="c-scene c-scene--river" aria-hidden="true">
      <span class="c-scene__light"></span>
      <span class="c-scene__water"></span>
      <span class="c-scene__land"></span>
      <span class="c-scene__boat"></span>
      <span class="c-scene__grain"></span>
    </div>
    <div class="c-container c-screen__grid">
      <div class="c-screen__copy">
        <h1>Giving is not open yet.</h1>
        <p class="c-screen__sub">The project is preparing its card payment account. This page does not accept or charge payments.</p>
        <div class="c-actions">
          <a class="c-button c-button--primary" href="#donation-goal-title">See donation status</a>
        </div>
      </div>
      <aside class="c-support" aria-label="Planned donation options">
        <p class="c-support__label">Support the Bay</p>
        <p class="c-support__amounts" aria-hidden="true"><span>$25</span><span class="is-selected">$50</span><span>$100</span></p>
        <span class="c-support__cta" aria-hidden="true">Give</span>
        <p class="c-support__note">Amount selection is a preview. Giving is not open yet and no payment will be taken.</p>
      </aside>
    </div>
  </section>

  <section class="c-screen-ledger c-screen-ledger--soft" aria-labelledby="donation-goal-title">
    <div class="c-container">
      <section class="c-donation-ledger" aria-labelledby="donation-goal-title" data-reveal>
        <div><h2 id="donation-goal-title">Project demo ledger</h2><p>Demo goal: $2,500 USD. This is a record of test or entered gifts, not a live fundraiser.</p></div>
        <div class="c-donation-ledger__progress">
        <c:choose>
          <c:when test="${donationProgressUnavailable}">
            <p class="c-status" role="status">Recorded donation totals are temporarily unavailable. Please check back later.</p>
          </c:when>
          <c:when test="${not empty donationProgress}">
            <p>Recorded successful USD donations: <strong><c:out value="${donationProgress.amount}" /></strong>
              of <c:out value="${donationProgress.goal}" /> from
              <c:out value="${donationProgress.count}" /> recorded gifts.</p>
            <progress aria-label="Recorded donation goal progress" max="100" value="${donationProgress.percent}">
              <c:out value="${donationProgress.percent}" />%
            </progress>
            <p>This is a ledger summary for the project demo. Records may represent test payments;
              this figure does not verify funds received by the organization.</p>
          </c:when>
        </c:choose>
        </div>
      </section>
    </div>
  </section>
</layout:page>
