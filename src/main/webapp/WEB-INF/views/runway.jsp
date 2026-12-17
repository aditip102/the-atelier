<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Runway | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/runway.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main class="runway-page">

    <section class="runway-hero">

        <span class="runway-eyebrow">
            THE ATELIER — PRIVATE EXHIBITION
        </span>

        <h1>The Runway<span>.</span></h1>

        <p class="runway-subtitle">
            Where imagination becomes an exhibition.
        </p>

        <p class="runway-intro">
            Every silhouette tells a story. Explore your creations,
            revisit your inspirations and celebrate the art of design.
        </p>

        <a href="${pageContext.request.contextPath}/studio"
           class="runway-button">
            Create a New Design &rarr;
        </a>

    </section>

    <!-- RUNWAY STATISTICS -->

    <section class="runway-stats">

        <div class="runway-stat">
            <strong>${designs.size()}</strong>
            <span>Original Creations</span>
        </div>

        <div class="runway-stat">
            <strong>${collections.size()}</strong>
            <span>Collections</span>
        </div>

        <div class="runway-stat">
            <strong>&infin;</strong>
            <span>Creative Possibilities</span>
        </div>

    </section>

    <!-- DESIGN EXHIBITION -->

    <section class="runway-exhibition">

        <div class="exhibition-heading">

            <div>

                <span class="runway-eyebrow">
                    THE DESIGN ARCHIVE
                </span>

                <h2>Your Exhibition</h2>

            </div>

            <span id="designCount">
                ${designs.size()} creations
            </span>

        </div>

        <!-- SEARCH AND FILTERS -->

        <div class="runway-filters">

            <input type="search"
                   id="runwaySearch"
                   placeholder="Search your creations..."
                   aria-label="Search designs">

            <select id="garmentFilter"
                    aria-label="Filter by garment">

                <option value="">All Garments</option>

            </select>

            <select id="seasonFilter"
                    aria-label="Filter by season">

                <option value="">All Seasons</option>

            </select>

            <button type="button"
                    id="resetFilters">
                Reset
            </button>

        </div>

        <c:choose>

            <c:when test="${empty designs}">

                <div class="runway-empty">

                    <span class="empty-symbol">&#10023;</span>

                    <h2>Your runway awaits.</h2>

                    <p>
                        Every great collection begins with
                        a single idea.
                    </p>

                    <a href="${pageContext.request.contextPath}/studio"
                       class="runway-button">
                        Design Your First Piece
                    </a>

                </div>

            </c:when>

            <c:otherwise>

                <div class="runway-grid" id="runwayGrid">

                    <c:forEach var="design"
                               items="${designs}"
                               varStatus="loop">

                        <article class="runway-card"
                                 data-name="<c:out value='${design.name}'/>"
                                 data-garment="<c:out value='${design.garmentType}'/>"
                                 data-season="<c:out value='${design.season}'/>"
                                 data-color="<c:out value='${design.color}'/>"
                                 data-fabric="<c:out value='${design.fabric}'/>"
                                 data-pattern="<c:out value='${design.pattern}'/>"
                                 data-notes="<c:out value='${design.notes}'/>">

                            <div class="runway-art">

                                <span class="look-number">
                                    LOOK ${loop.count}
                                </span>

                                <div class="garment-illustration"></div>

                                <span class="art-label">
                                    ATELIER ORIGINAL
                                </span>

                            </div>

                            <div class="runway-card-body">

                                <span class="design-category">

                                    <c:out value="${design.garmentType}"/>

                                </span>

                                <h3>

                                    <c:out value="${design.name}"/>

                                </h3>

                                <div class="design-meta">

                                    <span>

                                        <c:out value="${design.fabric}"/>

                                    </span>

                                    <span>

                                        <c:out value="${design.season}"/>

                                    </span>

                                </div>

                                <div class="design-color">

                                    <span class="color-dot"></span>

                                    <span>

                                        <c:out value="${design.color}"/>

                                    </span>

                                </div>

                                <button type="button"
                                        class="view-design">

                                    Explore Design &rarr;

                                </button>

                            </div>

                        </article>

                    </c:forEach>

                </div>

                <div id="noResults"
                     class="runway-empty"
                     hidden>

                    <h2>No matching creations.</h2>

                    <p>Try a different search or filter.</p>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

    <!-- ATELIER PHILOSOPHY -->

    <section class="runway-quote">

        <span>THE ART OF CREATION</span>

        <h2>
            Fashion begins where imagination
            refuses to end.
        </h2>

        <p>THE ATELIER</p>

    </section>

</main>

<!-- DESIGN DETAILS MODAL -->

<dialog id="designModal" class="runway-modal">

    <button type="button"
            id="closeModal"
            class="modal-close"
            aria-label="Close design">

        &times;

    </button>

    <div id="modalArt" class="modal-art"></div>

    <div class="modal-content">

        <span class="runway-eyebrow">
            ATELIER ORIGINAL
        </span>

        <h2 id="modalName"></h2>

        <div class="modal-details">

            <div>

                <span>Garment</span>

                <strong id="modalGarment"></strong>

            </div>

            <div>

                <span>Fabric</span>

                <strong id="modalFabric"></strong>

            </div>

            <div>

                <span>Season</span>

                <strong id="modalSeason"></strong>

            </div>

            <div>

                <span>Pattern</span>

                <strong id="modalPattern"></strong>

            </div>

            <div>

                <span>Colour</span>

                <strong id="modalColor"></strong>

            </div>

        </div>

        <h3>Design Notes</h3>

        <p id="modalNotes"></p>

    </div>

</dialog>

<%@ include file="components/footer.jsp" %>

<script src="${pageContext.request.contextPath}/assets/js/runway.js"></script>

</body>

</html>