<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Daily Muse | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/challenges.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main>

    <section class="page-banner">

        <span class="eyebrow">

            CHAPTER 05 — THE CREATIVE RITUAL

        </span>

        <h1>The Daily Muse</h1>

        <p>
            For the days when imagination needs
            a little invitation.
        </p>

    </section>

    <div class="page-container">

        <!-- FEATURED CHALLENGE -->

        <section class="muse-feature">

            <div class="muse-decoration">

                &#10023;

            </div>

            <span class="muse-label">

                YOUR CREATIVE INVITATION

            </span>

            <c:choose>

                <c:when test="${not empty challenge}">

                    <h2>

                        <c:out value="${challenge.title}"/>

                    </h2>

                    <div class="muse-tags">

                        <span>

                            <c:out value="${challenge.difficulty}"/>

                        </span>

                        <span>

                            <c:out value="${challenge.theme}"/>

                        </span>

                    </div>

                    <p class="muse-description">

                        <c:out value="${challenge.description}"/>

                    </p>

                    <div class="muse-actions">

                        <a href="${pageContext.request.contextPath}/studio"
                           class="btn muse-primary">

                            Accept the Challenge

                        </a>

                        <a href="${pageContext.request.contextPath}/challenges"
                           class="btn muse-secondary">

                            &#8635; Inspire Me Again

                        </a>

                    </div>

                </c:when>

                <c:otherwise>

                    <h2>Find Your Inspiration</h2>

                    <p>No creative challenges are available yet.</p>

                </c:otherwise>

            </c:choose>

            <div class="muse-bottom-text">

                IMAGINE. EXPERIMENT. CREATE.

            </div>

        </section>

        <!-- CREATIVE PROCESS -->

        <section class="creative-process">

            <div class="section-heading">

                <span class="eyebrow">

                    THE ATELIER RITUAL

                </span>

                <h2>From Inspiration to Creation</h2>

            </div>

            <div class="process-grid">

                <article class="process-card">

                    <span class="process-number">01</span>

                    <h3>Discover</h3>

                    <p>
                        Begin with a creative prompt.
                        Explore its mood, story and aesthetic.
                    </p>

                </article>

                <article class="process-card">

                    <span class="process-number">02</span>

                    <h3>Experiment</h3>

                    <p>
                        Visit the Colour Lab and Fabric Archive.
                        Find materials and colours that express your vision.
                    </p>

                </article>

                <article class="process-card">

                    <span class="process-number">03</span>

                    <h3>Create</h3>

                    <p>
                        Bring your interpretation to life
                        in the Design Studio.
                    </p>

                </article>

                <article class="process-card">

                    <span class="process-number">04</span>

                    <h3>Curate</h3>

                    <p>
                        Save your creation and organise your
                        ideas into a personal fashion collection.
                    </p>

                </article>

            </div>

        </section>

        <!-- CHALLENGE ARCHIVE -->

        <section class="challenge-archive">

            <div class="section-heading">

                <span class="eyebrow">

                    THE INSPIRATION LIBRARY

                </span>

                <h2>Explore All Challenges</h2>

                <p>

                    A collection of creative invitations
                    for every kind of designer.

                </p>

            </div>

            <div class="challenge-grid">

                <c:forEach var="item"
                           items="${challenges}"
                           varStatus="loop">

                    <article class="challenge-card">

                        <div class="challenge-top">

                            <span class="challenge-number">

                                MUSE / ${loop.count}

                            </span>

                            <span class="challenge-difficulty"
                                  data-level="<c:out value='${item.difficulty}'/>">

                                <c:out value="${item.difficulty}"/>

                            </span>

                        </div>

                        <div class="challenge-symbol">

                            &#10023;

                        </div>

                        <span class="challenge-theme">

                            <c:out value="${item.theme}"/>

                        </span>

                        <h3>

                            <c:out value="${item.title}"/>

                        </h3>

                        <p>

                            <c:out value="${item.description}"/>

                        </p>

                        <a href="${pageContext.request.contextPath}/studio"
                           class="challenge-link">

                            Start Creating &#8599;

                        </a>

                    </article>

                </c:forEach>

            </div>

        </section>

        <section class="muse-quote">

            <span>&#10077;</span>

            <h2>
                Creativity begins where perfection ends.
            </h2>

            <p>

                THE ATELIER MANIFESTO

            </p>

        </section>

    </div>

</main>

<%@ include file="components/footer.jsp" %>

</body>

</html>