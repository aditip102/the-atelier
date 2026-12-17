<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Design Studio | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/studio.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main>

    <section class="page-banner">

        <span class="eyebrow">CHAPTER 01 — THE ART OF CREATION</span>

        <h1>The Design Studio</h1>

        <p>
            Every masterpiece begins with an idea.
            Bring yours to life.
        </p>

    </section>

    <div class="studio-layout">

        <!-- DESIGN CONTROLS -->

        <section class="panel studio-controls">

            <span class="eyebrow">YOUR CREATIVE WORKSPACE</span>

            <h2>Design Your Piece</h2>

            <form method="post"
                  action="${pageContext.request.contextPath}/studio"
                  id="designForm">

                <div class="form-group">

                    <label for="designName">Name your creation</label>

                    <input type="text"
                           id="designName"
                           name="name"
                           placeholder="e.g. Midnight in Paris"
                           maxlength="100"
                           required>

                </div>

                <div class="form-group">

                    <label for="garment">Silhouette</label>

                    <select id="garment" name="garment">

                        <option value="gown">Evening Gown</option>
                        <option value="dress">Cocktail Dress</option>
                        <option value="blazer">Tailored Blazer</option>
                        <option value="skirt">Midi Skirt</option>
                        <option value="blouse">Elegant Blouse</option>
                        <option value="trousers">Wide Leg Trousers</option>

                    </select>

                </div>

                <div class="form-row">

                    <div class="form-group">

                        <label for="primaryColor">Primary Colour</label>

                        <input type="color"
                               id="primaryColor"
                               name="primaryColor"
                               value="#701c35"
                               data-color-target="primaryHex">

                        <span class="hex-label" id="primaryHex"></span>

                    </div>

                    <div class="form-group">

                        <label for="accentColor">Accent Colour</label>

                        <input type="color"
                               id="accentColor"
                               name="accentColor"
                               value="#b89568"
                               data-color-target="accentHex">

                        <span class="hex-label" id="accentHex"></span>

                    </div>

                </div>

                <div class="form-group">

                    <label for="fabric">Fabric</label>

                    <select id="fabric" name="fabric">

                        <option>Silk</option>
                        <option>Satin</option>
                        <option>Velvet</option>
                        <option>Chiffon</option>
                        <option>Cotton</option>
                        <option>Linen</option>
                        <option>Organza</option>
                        <option>Denim</option>
                        <option>Lace</option>

                    </select>

                </div>

                <div class="form-group">

                    <label for="pattern">Pattern</label>

                    <select id="pattern" name="pattern">

                        <option value="solid">Solid</option>
                        <option value="stripes">Stripes</option>
                        <option value="dots">Polka Dots</option>
                        <option value="floral">Floral</option>
                        <option value="checks">Checks</option>

                    </select>

                </div>

                <div class="form-group">

                    <label for="occasion">Occasion</label>

                    <select id="occasion" name="occasion">

                        <option>Evening Wear</option>
                        <option>Casual</option>
                        <option>Formal</option>
                        <option>Party</option>
                        <option>Wedding</option>
                        <option>Runway</option>

                    </select>

                </div>

                <div class="form-group">

                    <label for="description">Design Notes</label>

                    <textarea id="description"
                              name="description"
                              placeholder="What inspired this creation?"
                              maxlength="1000"
                              data-counter="notesCounter"></textarea>

                    <span class="hex-label" id="notesCounter"></span>

                </div>

                <div class="form-actions">

                    <button type="submit"
                            class="btn btn-primary">

                        Save Creation

                    </button>

                    <button type="reset"
                            class="btn btn-outline">

                        Start Again

                    </button>

                </div>

            </form>

        </section>

        <!-- LIVE PREVIEW -->

        <section class="studio-preview">

            <div class="preview-heading">

                <span class="eyebrow">THE FITTING ROOM</span>

                <h2 id="previewTitle">Untitled Creation</h2>

                <span class="live-badge">● LIVE PREVIEW</span>

            </div>

            <div class="fashion-canvas">

                <svg id="garmentPreview"
                     viewBox="0 0 300 420"
                     xmlns="http://www.w3.org/2000/svg"
                     role="img"
                     aria-label="Live garment illustration">

                    <defs>

                        <pattern id="stripes"
                                 width="16"
                                 height="16"
                                 patternUnits="userSpaceOnUse">

                            <path d="M0 0 V16"
                                  class="pattern-accent"
                                  stroke-width="5"/>

                        </pattern>

                        <pattern id="dots"
                                 width="22"
                                 height="22"
                                 patternUnits="userSpaceOnUse">

                            <circle cx="11"
                                    cy="11"
                                    r="3"
                                    class="pattern-fill"/>

                        </pattern>

                        <pattern id="floral"
                                 width="35"
                                 height="35"
                                 patternUnits="userSpaceOnUse">

                            <path d="M17 7
                                     Q30 8 22 17
                                     Q30 27 17 23
                                     Q5 30 11 17
                                     Q4 5 17 7 Z"
                                  class="pattern-fill"/>

                        </pattern>

                        <pattern id="checks"
                                 width="24"
                                 height="24"
                                 patternUnits="userSpaceOnUse">

                            <path d="M0 0 H24 M0 0 V24"
                                  class="pattern-accent"
                                  stroke-width="4"/>

                        </pattern>

                        <linearGradient id="fabricShine">

                            <stop offset="0%"
                                  stop-color="white"
                                  stop-opacity="0"/>

                            <stop offset="50%"
                                  stop-color="white"
                                  stop-opacity="0.5"/>

                            <stop offset="100%"
                                  stop-color="white"
                                  stop-opacity="0"/>

                        </linearGradient>

                    </defs>

                    <!-- MANNEQUIN -->

                    <g fill="#D8B8A0">

                        <ellipse cx="150" cy="38"
                                 rx="20" ry="26"/>

                        <rect x="140" y="58"
                              width="20" height="28"/>

                        <path d="M120 80
                                 Q150 68 180 80
                                 L170 190
                                 L180 245
                                 L120 245
                                 L130 190 Z"/>

                        <path d="M120 85 L92 190
                                 M180 85 L208 190"
                              stroke="#D8B8A0"
                              stroke-width="13"
                              stroke-linecap="round"/>

                        <path d="M137 230 L130 395
                                 M163 230 L170 395"
                              stroke="#D8B8A0"
                              stroke-width="17"
                              stroke-linecap="round"/>

                    </g>

                    <!-- DYNAMIC GARMENT -->

                    <path id="garmentShape"
                          fill="#701c35"
                          stroke="#b89568"
                          stroke-width="2"/>

                    <path id="patternLayer"
                          opacity="0.6"
                          pointer-events="none"/>

                    <path id="shineLayer"
                          fill="url(#fabricShine)"
                          opacity="0.2"
                          pointer-events="none"/>

                    <path id="garmentDetails"
                          fill="none"
                          stroke="#b89568"
                          stroke-width="2"/>

                </svg>

            </div>

            <div class="preview-information">

                <div>
                    <span>SILHOUETTE</span>
                    <strong id="previewGarment">Evening Gown</strong>
                </div>

                <div>
                    <span>FABRIC</span>
                    <strong id="previewFabric">Silk</strong>
                </div>

                <div>
                    <span>OCCASION</span>
                    <strong id="previewOccasion">Evening Wear</strong>
                </div>

            </div>

            <div class="preview-caption">

                THE ATELIER — ORIGINAL DESIGN SERIES

            </div>

        </section>

    </div>

</main>

<%@ include file="components/footer.jsp" %>

<script src="${pageContext.request.contextPath}/assets/js/studio.js"></script>

</body>

</html>