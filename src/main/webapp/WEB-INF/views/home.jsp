<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>The Atelier | Your Personal Fashion House</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main>

    <section class="hero">

        <div class="hero-content">

            <span class="eyebrow">
                EST. 2026 — THE CREATIVE EDIT
            </span>

            <h1>
                Where imagination
                <br>
                meets <em>couture.</em>
            </h1>

            <p>
                A little corner of the fashion world,
                entirely yours. Explore colours, experiment
                with silhouettes and bring your creative
                visions to life.
            </p>

            <div class="hero-buttons">

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/studio">
                    Enter the Studio
                </a>

                <a class="btn btn-outline"
                   href="${pageContext.request.contextPath}/runway">
                    Explore the Runway
                </a>

            </div>

        </div>

        <div class="hero-art">

            <span class="edition-label">
                VOL. 01 — THE ATELIER
            </span>

            <svg viewBox="0 0 300 420"
                 xmlns="http://www.w3.org/2000/svg"
                 role="img"
                 aria-label="Illustration of a couture evening gown">

                <circle cx="150" cy="45" r="22"
                        fill="#D8B8A0"/>

                <path d="M128 75
                         Q150 100 172 75
                         L190 120
                         L168 180
                         Q210 245 265 390
                         Q150 425 35 390
                         Q90 245 132 180
                         L110 120 Z"
                      fill="#701C35"
                      stroke="#B89568"
                      stroke-width="2"/>

                <path d="M132 180 Q150 190 168 180"
                      fill="none"
                      stroke="#D4B483"
                      stroke-width="5"/>

                <path d="M145 195 Q110 300 85 390
                         M155 195 Q190 300 215 390
                         M150 195 L150 405"
                      fill="none"
                      stroke="#B89568"
                      stroke-width="1.5"
                      opacity="0.6"/>

            </svg>

            <span class="art-caption">
                FIG. 01 — AN ODE TO ELEGANCE
            </span>

        </div>

    </section>

    <section class="editorial-strip">

        <span>IMAGINE</span>
        <span>✦</span>
        <span>EXPERIMENT</span>
        <span>✦</span>
        <span>CREATE</span>
        <span>✦</span>
        <span>EXPRESS</span>

    </section>

    <section class="features-section">

        <div class="section-heading">

            <span class="eyebrow">THE CREATIVE DIRECTORY</span>

            <h2>Inside the Atelier</h2>

            <p>Eight spaces. Endless possibilities.</p>

        </div>

        <div class="feature-grid">

            <a class="feature-card"
               href="${pageContext.request.contextPath}/studio">

                <span class="feature-number">01</span>
                <span class="feature-icon">✂</span>

                <h3>Design Studio</h3>

                <p>Create your own fashion pieces using
                   silhouettes, fabrics and colours.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/collections">

                <span class="feature-number">02</span>
                <span class="feature-icon">◇</span>

                <h3>Collections</h3>

                <p>Curate your designs into beautifully
                   themed fashion collections.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/colorlab">

                <span class="feature-number">03</span>
                <span class="feature-icon">◉</span>

                <h3>Colour Lab</h3>

                <p>Experiment with colour combinations
                   and create signature palettes.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/fabrics">

                <span class="feature-number">04</span>
                <span class="feature-icon">▧</span>

                <h3>Fabric Archive</h3>

                <p>Discover textures, materials and
                   the language of fabrics.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/challenges">

                <span class="feature-number">05</span>
                <span class="feature-icon">✧</span>

                <h3>Daily Muse</h3>

                <p>Find inspiration through creative
                   fashion design challenges.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/moodboard">

                <span class="feature-number">06</span>
                <span class="feature-icon">▦</span>

                <h3>Moodboard</h3>

                <p>Bring colours, ideas and aesthetic
                   concepts together.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/runway">

                <span class="feature-number">07</span>
                <span class="feature-icon">♢</span>

                <h3>The Runway</h3>

                <p>Give your finished creations
                   their own moment in the spotlight.</p>

                <span class="feature-link">Discover →</span>

            </a>

            <a class="feature-card"
               href="${pageContext.request.contextPath}/sketchbook">

                <span class="feature-number">08</span>
                <span class="feature-icon">✎</span>

                <h3>The Sketchbook</h3>

                <p>A private creative journal for
                   ideas, concepts and future designs.</p>

                <span class="feature-link">Discover →</span>

            </a>

        </div>

    </section>

    <section class="quote-section">

        <span class="eyebrow">THE ATELIER PHILOSOPHY</span>

        <blockquote>
            "Every beautiful creation begins
            with a little imagination."
        </blockquote>

        <span>— THE ATELIER</span>

    </section>

</main>

<%@ include file="components/footer.jsp" %>

</body>

</html>