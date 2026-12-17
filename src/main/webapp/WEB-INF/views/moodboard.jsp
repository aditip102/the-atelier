<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Moodboard | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/moodboard.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<div class="mb-page">

    <section class="mb-heading">

        <span class="mb-eyebrow">
            THE ATELIER — CREATIVE WORKSPACE
        </span>

        <h1>The Moodboard</h1>

        <p>
            Every collection begins with a feeling.
            Gather your colours, textures and ideas
            into something uniquely yours.
        </p>

    </section>

    <section class="mb-workspace">

        <div class="mb-controls">

            <span class="mb-eyebrow">01 / CREATE</span>

            <h2>Your Inspiration</h2>

            <form id="moodboardForm"
                  method="post"
                  action="${pageContext.request.contextPath}/moodboard">

                <input type="hidden"
                       name="id"
                       id="boardId">

                <input type="hidden"
                       name="boardData"
                       id="boardData">

                <label for="boardName">Moodboard Name</label>

                <input type="text"
                       id="boardName"
                       name="name"
                       maxlength="100"
                       placeholder="e.g. A Parisian Winter"
                       required>

                <label for="boardTheme">Aesthetic</label>

                <select name="theme" id="boardTheme">

                    <option value="Old Money">Old Money</option>
                    <option value="Dark Academia">Dark Academia</option>
                    <option value="Coquette">Coquette</option>
                    <option value="Quiet Luxury">Quiet Luxury</option>
                    <option value="Parisian Chic">Parisian Chic</option>
                    <option value="Vintage Romance">Vintage Romance</option>
                    <option value="Earthy Minimalism">Earthy Minimalism</option>
                    <option value="Midnight Glamour">Midnight Glamour</option>
                    <option value="Custom">Custom</option>

                </select>

                <label>Colour Story</label>

                <div class="mb-colour-inputs">

                    <input type="color"
                           id="mbColor1"
                           aria-label="Colour 1"
                           value="#632B35">

                    <input type="color"
                           id="mbColor2"
                           aria-label="Colour 2"
                           value="#E8DCC8">

                    <input type="color"
                           id="mbColor3"
                           aria-label="Colour 3"
                           value="#B59B72">

                    <input type="color"
                           id="mbColor4"
                           aria-label="Colour 4"
                           value="#30352C">

                    <input type="color"
                           id="mbColor5"
                           aria-label="Colour 5"
                           value="#F6F1E8">

                </div>

                <label for="boardPattern">
                    Texture & Pattern
                </label>

                <select id="boardPattern">

                    <option value="linen">Soft Linen</option>
                    <option value="stripes">Classic Stripes</option>
                    <option value="checks">Heritage Checks</option>
                    <option value="dots">Vintage Polka Dots</option>
                    <option value="silk">Silk Gradient</option>
                    <option value="solid">Minimal Solid</option>

                </select>

                <label for="boardDescription">
                    Creative Notes
                </label>

                <textarea name="description"
                          id="boardDescription"
                          rows="5"
                          maxlength="2000"
                          placeholder="Describe the feeling, silhouette, textures or story behind your inspiration..."></textarea>

                <div class="mb-actions">

                    <button type="button"
                            class="mb-button mb-outline"
                            id="randomBoard">

                        Surprise Me

                    </button>

                    <button type="submit"
                            class="mb-button mb-primary"
                            id="saveBoard">

                        Save Moodboard

                    </button>

                    <button type="button"
                            class="mb-button mb-outline"
                            id="resetBoard">

                        Reset

                    </button>

                </div>

            </form>

        </div>

        <!-- LIVE MOODBOARD PREVIEW -->

        <div class="mb-preview">

            <div class="mb-preview-top">

                <span>02 / THE VISUAL STORY</span>

                <span>LIVE PREVIEW</span>

            </div>

            <div class="mb-canvas" id="boardCanvas">

                <div class="mb-canvas-title">

                    <small>THE ATELIER</small>

                    <h2 id="previewBoardName">
                        Untitled Moodboard
                    </h2>

                    <p id="previewBoardTheme">
                        Old Money
                    </p>

                </div>

                <div class="mb-art-grid">

                    <div class="mb-art-one">

                        <span>01</span>

                        <div class="mb-arch"></div>

                        <small>FORM & SILHOUETTE</small>

                    </div>

                    <div class="mb-art-two">

                        <span>02</span>

                        <div class="mb-pattern"
                             id="previewPattern"></div>

                        <small>TEXTURE STUDY</small>

                    </div>

                    <div class="mb-art-three">

                        <span>03</span>

                        <div class="mb-circle"></div>

                        <small>COLOUR & BALANCE</small>

                    </div>

                </div>

                <div class="mb-preview-palette">

                    <div id="swatch1"></div>

                    <div id="swatch2"></div>

                    <div id="swatch3"></div>

                    <div id="swatch4"></div>

                    <div id="swatch5"></div>

                </div>

                <div class="mb-story">

                    <span>THE CREATIVE DIRECTION</span>

                    <p id="previewBoardNotes">
                        A little inspiration goes a long way.
                    </p>

                </div>

                <div class="mb-canvas-footer">

                    <span>DESIGNED AT THE ATELIER</span>

                    <span>EST. 2026</span>

                </div>

            </div>

        </div>

    </section>

    <!-- SAVED MOODBOARDS -->

    <section class="mb-archive">

        <span class="mb-eyebrow">
            03 / YOUR ARCHIVE
        </span>

        <h2>Saved Inspirations</h2>

        <p>
            A collection of your creative thoughts,
            visual stories and future ideas.
        </p>

        <c:choose>

            <c:when test="${empty moodboards}">

                <div class="mb-empty">

                    <span>✧</span>

                    <h3>Your archive awaits.</h3>

                    <p>
                        Create your first moodboard
                        and begin your visual journey.
                    </p>

                </div>

            </c:when>

            <c:otherwise>

                <div class="mb-saved-grid">

                    <c:forEach var="board"
                               items="${moodboards}">

                        <article class="mb-saved-card"
                                 data-id="${board.id}"
                                 data-name="<c:out value='${board.name}'/>"
                                 data-theme="<c:out value='${board.theme}'/>"
                                 data-description="<c:out value='${board.description}'/>"
                                 data-board="<c:out value='${board.boardData}'/>">

                            <div class="mb-saved-palette">

                                <div></div>

                                <div></div>

                                <div></div>

                                <div></div>

                                <div></div>

                            </div>

                            <div class="mb-saved-content">

                                <span class="mb-eyebrow">

                                    <c:out value="${board.theme}"/>

                                </span>

                                <h3>

                                    <c:out value="${board.name}"/>

                                </h3>

                                <p>

                                    <c:out value="${board.description}"/>

                                </p>

                                <div class="mb-card-actions">

                                    <button type="button"
                                            class="mb-button mb-outline mb-edit">

                                        Edit

                                    </button>

                                    <form method="post"
                                          class="mb-delete-form"
                                          action="${pageContext.request.contextPath}/moodboard">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="id"
                                               value="${board.id}">

                                        <button type="submit"
                                                class="mb-delete">

                                            Delete

                                        </button>

                                    </form>

                                </div>

                            </div>

                        </article>

                    </c:forEach>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

    <!-- ATELIER PHILOSOPHY -->

    <section class="mb-quote">

        <span>THE ATELIER PHILOSOPHY</span>

        <h2>
            "Before fashion becomes fabric,
            it begins as imagination."
        </h2>

    </section>

</div>

<%@ include file="components/footer.jsp" %>

<script src="${pageContext.request.contextPath}/assets/js/moodboard.js"></script>

</body>

</html>