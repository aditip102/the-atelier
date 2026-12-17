<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Colour Lab | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/colorlab.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main>

    <section class="page-banner">

        <span class="eyebrow">
            CHAPTER 03 — THE LANGUAGE OF COLOUR
        </span>

        <h1>The Colour Lab</h1>

        <p>
            Discover the emotions, stories and possibilities
            hidden within every shade.
        </p>

    </section>

    <div class="page-container">

        <section class="panel">

            <div class="section-heading">

                <span class="eyebrow">THE PALETTE WORKSHOP</span>

                <h2>Compose Your Colours</h2>

                <p>Experiment with the art of colour harmony.</p>

            </div>

            <div class="palette-controls">

                <div class="form-group">

                    <label for="baseColor">Base Colour</label>

                    <input type="color"
                           id="baseColor"
                           value="#701c35">

                </div>

                <div class="form-group">

                    <label for="harmony">Colour Harmony</label>

                    <select id="harmony">

                        <option value="analogous">
                            Analogous
                        </option>

                        <option value="complementary">
                            Complementary
                        </option>

                        <option value="monochromatic">
                            Monochromatic
                        </option>

                        <option value="triadic">
                            Triadic
                        </option>

                        <option value="split">
                            Split Complementary
                        </option>

                    </select>

                </div>

                <button type="button"
                        id="generatePalette"
                        class="btn btn-primary">

                    Generate Palette

                </button>

                <button type="button"
                        id="randomPalette"
                        class="btn btn-outline">

                    Surprise Me

                </button>

            </div>

            <p id="harmonyDescription"
               class="harmony-description"></p>

            <form method="post"
                  action="${pageContext.request.contextPath}/colorlab">

                <div class="palette-display">

                    <c:forEach var="i" begin="1" end="5">

                        <div class="swatch">

                            <div class="swatch-color"
                                 id="swatch${i}">

                                <span>
                                    SHADE 0${i}
                                </span>

                            </div>

                            <div class="swatch-info">

                                <button type="button"
                                        class="copy-color"
                                        data-index="${i}"
                                        id="hex${i}">

                                    #000000

                                </button>

                                <input type="color"
                                       name="color${i}"
                                       id="color${i}"
                                       class="swatch-input"
                                       value="#000000">

                            </div>

                        </div>

                    </c:forEach>

                </div>

                <p id="copyMessage"
                   class="copy-message"
                   aria-live="polite">

                    Click any HEX code to copy it.

                </p>

                <div class="palette-save">

                    <div class="form-group">

                        <label for="paletteName">

                            Name Your Palette

                        </label>

                        <input type="text"
                               id="paletteName"
                               name="name"
                               maxlength="100"
                               placeholder="e.g. A Sunday in Florence"
                               required>

                    </div>

                    <button type="submit"
                            class="btn btn-primary">

                        Save Palette

                    </button>

                </div>

            </form>

        </section>

        <!-- COLOUR THEORY -->

        <section class="colour-theory">

            <div class="section-heading">

                <span class="eyebrow">A LITTLE COLOUR THEORY</span>

                <h2>The Art of Harmony</h2>

            </div>

            <div class="card-grid">

                <article class="card">

                    <span class="badge">01</span>

                    <h3>Analogous</h3>

                    <p>
                        Neighbouring colours on the colour wheel.
                        Soft, harmonious and naturally elegant.
                    </p>

                </article>

                <article class="card">

                    <span class="badge">02</span>

                    <h3>Complementary</h3>

                    <p>
                        Opposite colours on the colour wheel.
                        Bold contrasts and striking combinations.
                    </p>

                </article>

                <article class="card">

                    <span class="badge">03</span>

                    <h3>Monochromatic</h3>

                    <p>
                        Different shades of a single hue.
                        Refined, cohesive and timeless.
                    </p>

                </article>

                <article class="card">

                    <span class="badge">04</span>

                    <h3>Triadic</h3>

                    <p>
                        Three evenly spaced hues.
                        Balanced, playful and expressive.
                    </p>

                </article>

                <article class="card">

                    <span class="badge">05</span>

                    <h3>Split Complementary</h3>

                    <p>
                        A base hue with two neighbouring
                        hues of its complement.
                        Contrast with a softer balance.
                    </p>

                </article>

            </div>

        </section>

        <!-- SAVED PALETTES -->

        <section style="margin-top: 70px;">

            <div class="section-heading">

                <span class="eyebrow">YOUR COLOUR ARCHIVE</span>

                <h2>Saved Palettes</h2>

                <p>A collection of your favourite colour stories.</p>

            </div>

            <c:choose>

                <c:when test="${empty palettes}">

                    <div class="empty-state">

                        <h3>No palettes yet.</h3>

                        <p>
                            Create a beautiful colour combination
                            and save it to your archive.
                        </p>

                    </div>

                </c:when>

                <c:otherwise>

                    <div class="card-grid">

                        <c:forEach var="palette"
                                   items="${palettes}">

                            <article class="card saved-palette">

                                <div class="mini-palette">

                                    <div style="background:${palette.color1}"></div>
                                    <div style="background:${palette.color2}"></div>
                                    <div style="background:${palette.color3}"></div>
                                    <div style="background:${palette.color4}"></div>
                                    <div style="background:${palette.color5}"></div>

                                </div>

                                <h3>

                                    <c:out value="${palette.name}"/>

                                </h3>

                                <div class="saved-hex-codes">

                                    <span><c:out value="${palette.color1}"/></span>
                                    <span><c:out value="${palette.color2}"/></span>
                                    <span><c:out value="${palette.color3}"/></span>
                                    <span><c:out value="${palette.color4}"/></span>
                                    <span><c:out value="${palette.color5}"/></span>

                                </div>

                                <div class="card-actions">

                                    <form method="post"
                                          action="${pageContext.request.contextPath}/colorlab"
                                          data-confirm="Delete this colour palette?">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="id"
                                               value="${palette.id}">

                                        <button type="submit"
                                                class="btn btn-danger btn-small">

                                            Delete Palette

                                        </button>

                                    </form>

                                </div>

                            </article>

                        </c:forEach>

                    </div>

                </c:otherwise>

            </c:choose>

        </section>

    </div>

</main>

<%@ include file="components/footer.jsp" %>

<script src="${pageContext.request.contextPath}/assets/js/colorlab.js"></script>

</body>

</html>