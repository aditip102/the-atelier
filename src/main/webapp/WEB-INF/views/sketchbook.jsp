<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Sketchbook | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/sketchbook.css">

</head>

<body>

<jsp:include page="components/header.jsp"/>

<main class="sketchbook-page">

    <!-- HERO SECTION -->

    <section class="sketchbook-hero">

        <span class="journal-label">
            THE ATELIER / CREATIVE JOURNAL
        </span>

        <h1>The Sketchbook<span>.</span></h1>

        <p class="journal-subtitle">
            Where fleeting thoughts become timeless creations.
        </p>

        <p class="journal-intro">
            A private space for unfinished ideas, imagined silhouettes,
            little inspirations and everything you dream of creating.
        </p>

        <a href="#journalEditor" class="journal-primary">
            + Write a New Idea
        </a>

        <span class="hero-decoration" aria-hidden="true">
            S.
        </span>

    </section>

    <!-- STATISTICS -->

    <section class="journal-stats">

        <div class="journal-stat">

            <span>Total Ideas</span>

            <strong id="totalCount">0</strong>

            <small>Your creative archive</small>

        </div>

        <div class="journal-stat">

            <span>Drafts</span>

            <strong id="draftCount">0</strong>

            <small>Ideas waiting to bloom</small>

        </div>

        <div class="journal-stat">

            <span>In Progress</span>

            <strong id="progressCount">0</strong>

            <small>Currently creating</small>

        </div>

        <div class="journal-stat">

            <span>Completed</span>

            <strong id="completedCount">0</strong>

            <small>Dreams brought to life</small>

        </div>

    </section>

    <!-- JOURNAL EDITOR -->

    <section class="journal-editor-section"
             id="journalEditor">

        <div class="journal-editor-intro">

            <span class="journal-label">
                01 / CREATE
            </span>

            <h2>Dear Sketchbook...</h2>

            <p>
                Every beautiful creation begins with an idea.
                It doesn't have to be perfect.
                It just has to begin.
            </p>

            <div class="journal-quote">

                <span>✧</span>

                <blockquote>
                    Give your imagination somewhere to live.
                </blockquote>

            </div>

        </div>

        <div class="journal-paper">

            <div class="paper-heading">

                <span>THE CREATIVE JOURNAL</span>

                <span>EST. 2027</span>

            </div>

            <h3 id="editorHeading">A New Idea</h3>

            <form id="sketchForm"
                  method="post"
                  action="${pageContext.request.contextPath}/sketchbook">

                <input type="hidden"
                       name="id"
                       id="sketchId">

                <input type="hidden"
                       name="action"
                       value="save">

                <div class="journal-field">

                    <label for="sketchTitle">
                        Give your idea a name
                    </label>

                    <input type="text"
                           id="sketchTitle"
                           name="title"
                           maxlength="150"
                           placeholder="An evening in Paris..."
                           required>

                </div>

                <div class="journal-form-row">

                    <div class="journal-field">

                        <label for="sketchCategory">
                            Category
                        </label>

                        <select id="sketchCategory"
                                name="category">

                            <option>Outfit Concept</option>
                            <option>Silhouette Study</option>
                            <option>Styling Idea</option>
                            <option>Fabric Experiment</option>
                            <option>Collection Inspiration</option>
                            <option>Colour Exploration</option>
                            <option>Personal Notes</option>

                        </select>

                    </div>

                    <div class="journal-field">

                        <label for="sketchStatus">
                            Creative Status
                        </label>

                        <select id="sketchStatus"
                                name="status">

                            <option>Draft</option>
                            <option>In Progress</option>
                            <option>Completed</option>

                        </select>

                    </div>

                </div>

                <div class="journal-field">

                    <label for="sketchContent">
                        Your thoughts, ideas and inspirations
                    </label>

                    <textarea id="sketchContent"
                              name="content"
                              rows="9"
                              maxlength="10000"
                              placeholder="Imagine the colours, the textures, the movement..."></textarea>

                    <span class="journal-counter"
                          id="characterCount">

                        0 / 10000 characters

                    </span>

                </div>

                <div class="journal-form-actions">

                    <button type="submit"
                            class="journal-primary"
                            id="saveSketchButton">

                        Save to Sketchbook

                    </button>

                    <button type="button"
                            class="journal-secondary"
                            id="resetSketchButton">

                        Clear

                    </button>

                </div>

            </form>

        </div>

    </section>

    <!-- SAVED ENTRIES -->

    <section class="journal-archive">

        <div class="archive-heading">

            <div>

                <span class="journal-label">
                    02 / YOUR ARCHIVE
                </span>

                <h2>Pages of Imagination</h2>

                <p>
                    A collection of everything you've imagined.
                </p>

            </div>

            <span class="archive-number"
                  id="visibleCount">

                0 entries

            </span>

        </div>

        <!-- SEARCH AND FILTERS -->

        <div class="journal-toolbar">

            <input type="search"
                   id="journalSearch"
                   placeholder="Search your ideas..."
                   aria-label="Search journal entries">

            <select id="categoryFilter"
                    aria-label="Filter by category">

                <option value="all">All Categories</option>
                <option>Outfit Concept</option>
                <option>Silhouette Study</option>
                <option>Styling Idea</option>
                <option>Fabric Experiment</option>
                <option>Collection Inspiration</option>
                <option>Colour Exploration</option>
                <option>Personal Notes</option>

            </select>

            <select id="statusFilter"
                    aria-label="Filter by status">

                <option value="all">All Statuses</option>
                <option>Draft</option>
                <option>In Progress</option>
                <option>Completed</option>

            </select>

        </div>

        <!-- JOURNAL CARDS -->

        <div class="journal-grid" id="journalGrid">

            <c:forEach var="sketch"
                       items="${sketches}"
                       varStatus="loop">

                <article class="journal-card"
                         data-id="<c:out value='${sketch.id}'/>"
                         data-category="<c:out value='${sketch.category}'/>"
                         data-status="<c:out value='${sketch.status}'/>">

                    <div class="journal-card-top">

                        <span class="journal-page-number">
                            PAGE ${loop.count}
                        </span>

                        <span class="journal-status">

                            <c:out value="${sketch.status}"/>

                        </span>

                    </div>

                    <div class="journal-card-symbol">

                        ✧

                    </div>

                    <span class="journal-category">

                        <c:out value="${sketch.category}"/>

                    </span>

                    <h3 class="journal-card-title">

                        <c:out value="${sketch.title}"/>

                    </h3>

                    <p class="journal-card-content"><c:out value="${sketch.content}"/></p>

                    <div class="journal-card-actions">

                        <button type="button"
                                class="edit-sketch">

                            Edit Entry

                        </button>

                        <form method="post"
                              class="delete-sketch-form"
                              action="${pageContext.request.contextPath}/sketchbook">

                            <input type="hidden"
                                   name="action"
                                   value="delete">

                            <input type="hidden"
                                   name="id"
                                   value="<c:out value='${sketch.id}'/>">

                            <button type="submit"
                                    class="delete-sketch">

                                Delete

                            </button>

                        </form>

                    </div>

                </article>

            </c:forEach>

        </div>

        <!-- EMPTY STATE -->

        <div class="journal-empty"
             id="journalEmpty"
             hidden>

            <span>✎</span>

            <h3 id="emptyHeading">
                A beautiful blank page.
            </h3>

            <p id="emptyMessage">
                Your next great idea starts here.
            </p>

            <button type="button"
                    id="emptyAction"
                    class="journal-primary">

                Begin Writing

            </button>

        </div>

    </section>

    <!-- CLOSING SECTION -->

    <section class="journal-closing">

        <span>FROM THE DESK OF A DREAMER</span>

        <h2>
            Create freely.<br>
            Dream endlessly.
        </h2>

        <p>
            The world needs the things only you can imagine.
        </p>

        <span class="journal-signature">
            With love, The Atelier.
        </span>

    </section>

</main>

<jsp:include page="components/footer.jsp"/>

<script src="${pageContext.request.contextPath}/assets/js/sketchbook.js"
        defer></script>

</body>

</html>