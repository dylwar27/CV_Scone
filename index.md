---
layout: default
---
{%- comment -%}
═══════════════════════════════════════════════════════════════════════════════
 THE MAIN PAGE (rebuilt 2026-10-24 from SITE_TRACKS_2026-10-22.md).
 Dyl, 2026-10-22: drop the "pick the experience" chooser. The main page is a
 short general résumé with top results, and links at the bottom to one plain
 one-page résumé per track, each at its own address:
   /clinical  (clinical.md)  ·  /projects  (projects.md)  ·  /events  (events.md)
 Paths, not subdomains (Dyl, 2026-10-22). No Vimeo links anywhere (Dyl,
 2026-10-23).

 These pages are plain text in the template. They do NOT read _data/, so
 bin/pull-cv-data.sh never changes them. When a fact changes in the source
 database, change it here too.

 Old deep links (/#view-clinical, /#view-agency, /#view-arts, …) are forwarded
 to the matching track page by _includes/scripts.html.

 TRAINEE WORDING (2026-12-29): this site is public, so anywhere it names the
 clinical role it uses the full line: "Unlicensed Marriage and Family Therapist
 Trainee, Palo Alto University, Sexual and Gender Identities Clinic (SGIC).
 Supervised by a Licensed Psychologist, License #36631." Where space is tight
 (the hero tagline) "MFT Trainee" may stand, with the full line right beside it.
 Never bare "therapist", "counselor" or "clinician". The hero lead is the
 approved summary.main-cv (CV Database, Dec 29); it replaced "Two years running
 intake", which overstated Feb 2024 to Sep 2025.
═══════════════════════════════════════════════════════════════════════════════
{%- endcomment -%}

<header class="hero">
  <h1 class="hero__name">Dylan Ward</h1>
  <p class="hero__tagline">MFT Trainee and project manager &middot; Oakland, CA</p>
  <p class="meta-line">Unlicensed Marriage and Family Therapist Trainee, Palo Alto University, Sexual and Gender Identities Clinic (SGIC). Supervised by a Licensed Psychologist, License #36631.</p>
  <p class="hero__lead">I recently managed intake programs at a dual-diagnosis residential program in San Francisco. I rebuilt systems to support the job, including the referral pipeline, the utilization reporting, and program templates. Bed utilization went from averaging 62% to 78%+ while I had it. Before that, seven years of project management across media, tech and events.</p>
</header>

<section class="section" id="results">
  <h2 class="section__title">Selected results</h2>
  <article class="entry">
    <div class="entry__when">Results</div>
    <div class="entry__body">
      <ul>
        <li>Raised average bed utilization at PRC Baker Places from about 62% to 78%+, against a contract that paid for up to 80%, and set the agency up for a higher cap the next year.</li>
        <li>Built the digital referral process that moved four houses, partner jails and SF DPH off fax, published on the website and updated each round. Placements got 25&ndash;50% faster.</li>
        <li>Designed the harm reduction program for BAAAHS events of 200&ndash;800 people and wrote its five-tier escalation protocol. Changed the plan to contract EMTs after a crisis was covered only by attending doctors.</li>
        <li>Found senior-labor utilization running over target at Edelman DxI and brought the portfolio VP quarterly staffing recommendations. Utilization came back to target and portfolio margin rose 10% year over year.</li>
        <li>Built an automated Slack, Zapier and Airtable approval pipeline between Wegmans and Jump450 that cut asset time-to-market from 2&ndash;3 weeks to 3&ndash;4 days.</li>
      </ul>
    </div>
  </article>
</section>

<section class="section" id="now">
  <h2 class="section__title">Now</h2>
  <article class="entry">
    <div class="entry__when">Sep 2026 &ndash; Present</div>
    <div class="entry__body">
      <h3 class="entry__title">Unlicensed Marriage and Family Therapist Trainee</h3>
      <p class="entry__org">Palo Alto University, Sexual and Gender Identities Clinic (SGIC)</p>
      <p class="entry__meta">Supervised by a Licensed Psychologist, License #36631.</p>
    </div>
  </article>
  <article class="entry">
    <div class="entry__when">Expected 2027</div>
    <div class="entry__body">
      <h3 class="entry__title">M.A., Clinical Mental Health Counseling</h3>
      <p class="entry__org">Palo Alto University</p>
    </div>
  </article>
</section>

<section class="section" id="credentials">
  <h2 class="section__title">Credentials</h2>
  <ul class="creds">
    <li>MHRS (CA DHCS), NPI-registered</li>
    <li>PMP (Project Management Institute)</li>
    <li>Google Data Analytics Certificate</li>
    <li>B.A., University of Washington</li>
  </ul>
</section>

<section class="section" id="more">
  <h2 class="section__title">More</h2>
  <div class="actions" style="margin-top:1.25rem">
    <a class="btn btn--ghost" href="{{ '/clinical/' | relative_url }}">Clinical operations</a>
    <a class="btn btn--ghost" href="{{ '/projects/' | relative_url }}">Project management</a>
    <a class="btn btn--ghost" href="{{ '/events/' | relative_url }}">Events &amp; production</a>
    <a class="btn btn--ghost" href="{{ '/assets/Dylan_Ward_Resume.pdf' | relative_url }}">One-page r&eacute;sum&eacute; (PDF)</a>
  </div>
</section>
