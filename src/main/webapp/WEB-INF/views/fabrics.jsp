<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Fabric Archive | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/fabrics.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main>

    <section class="page-banner">

        <span class="eyebrow">
            CHAPTER 04 — THE ART OF TEXTILES
        </span>

        <h1>The Fabric Archive</h1>

        <p>
            Every masterpiece begins with a material.
            Discover the beauty woven into every fabric.
        </p>

    </section>

    <div class="page-container">

        <section class="fabric-intro">

            <span class="eyebrow">THE TEXTILE LIBRARY</span>

            <h2>Know Your Materials</h2>

            <p>
                Explore the textures, characteristics and
                creative possibilities of different fabrics.
                Find the perfect material for your next creation.
            </p>

        </section>

        <!-- SEARCH AND FILTERS -->

        <section class="fabric-filters">

            <div class="form-group">

                <label for="fabricSearch">Search the Archive</label>

                <input type="search"
                       id="fabricSearch"
                       placeholder="Search silk, cotton, velvet...">

            </div>

            <div class="form-group">

                <label for="seasonFilter">Filter by Season</label>

                <select id="seasonFilter">

                    <option value="">All Seasons</option>
                    <option value="spring">Spring</option>
                    <option value="summer">Summer</option>
                    <option value="autumn">Autumn / Fall</option>
                    <option value="winter">Winter</option>

                </select>

            </div>

            <button type="button"
                    id="clearFilters"
                    class="btn btn-outline">

                Clear Filters

            </button>

        </section>

        <p id="fabricCount" class="fabric-count"></p>

        <!-- FABRIC CARDS -->

        <div class="fabric-grid" id="fabricGrid">

            <c:forEach var="fabric"
                       items="${fabrics}"
                       varStatus="loop">

                <article class="fabric-card"
                         data-name="<c:out value='${fabric.name}'/>"
                         data-season="<c:out value='${fabric.season}'/>">

                    <div class="fabric-sample"
                         data-fabric="<c:out value='${fabric.name}'/>"
                         data-color="<c:out value='${fabric.color}'/>">

                        <span class="fabric-number">

                            TEXTILE / ${loop.count}

                        </span>

                        <span class="fabric-sample-name">

                            <c:out value="${fabric.name}"/>

                        </span>

                    </div>

                    <div class="fabric-content">

                        <span class="eyebrow">

                            MATERIAL STUDY

                        </span>

                        <h2>

                            <c:out value="${fabric.name}"/>

                        </h2>

                        <p class="fabric-description">

                            <c:out value="${fabric.description}"/>

                        </p>

                        <div class="fabric-details">

                            <div class="fabric-detail">

                                <span>TEXTURE</span>

                                <p>
                                    <c:out value="${fabric.texture}"/>
                                </p>

                            </div>

                            <div class="fabric-detail">

                                <span>BEST SEASON</span>

                                <p>
                                    <c:out value="${fabric.season}"/>
                                </p>

                            </div>

                            <div class="fabric-detail">

                                <span>PERFECT FOR</span>

                                <p>
                                    <c:out value="${fabric.suitableFor}"/>
                                </p>

                            </div>

                        </div>

                        <a href="${pageContext.request.contextPath}/studio"
                           class="fabric-link">

                            Explore in Design Studio &#8599;

                        </a>

                    </div>

                </article>

            </c:forEach>

        </div>

        <div id="noFabrics"
             class="empty-state"
             hidden>

            <h3>No matching fabrics.</h3>

            <p>
                Try another search or explore a different season.
            </p>

        </div>

        <section class="fabric-note">

            <span class="eyebrow">A DESIGNER'S NOTE</span>

            <h2>Material is a language.</h2>

            <p>
                Silk whispers elegance. Linen speaks of simplicity.
                Velvet carries drama. Cotton celebrates comfort.
                The fabric you choose becomes part of the story
                your design tells.
            </p>

            <a href="${pageContext.request.contextPath}/studio"
               class="btn btn-primary">

                Create Something Beautiful

            </a>

        </section>

    </div>

</main>

<%@ include file="components/footer.jsp" %>

<script src="${pageContext.request.contextPath}/assets/js/fabrics.js"></script>

</body>

</html>