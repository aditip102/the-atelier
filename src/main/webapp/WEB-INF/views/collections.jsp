<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Collections | The Atelier</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">

</head>

<body>

<%@ include file="components/header.jsp" %>

<main>

    <section class="page-banner">

        <span class="eyebrow">
            CHAPTER 02 — CURATED CREATIONS
        </span>

        <h1>The Collections</h1>

        <p>
            Every collection tells a story.
            What will yours say?
        </p>

    </section>

    <div class="page-container">

        <section class="panel">

            <span class="eyebrow">A NEW FASHION STORY</span>

            <h2>Create a Collection</h2>

            <form method="post"
                  action="${pageContext.request.contextPath}/collections">

                <div class="form-row">

                    <div class="form-group">

                        <label for="collectionName">
                            Collection Name
                        </label>

                        <input type="text"
                               id="collectionName"
                               name="name"
                               placeholder="e.g. Midnight in Paris"
                               maxlength="100"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="season">Season</label>

                        <select id="season" name="season">

                            <option>Spring / Summer</option>
                            <option>Autumn / Winter</option>
                            <option>Resort</option>
                            <option>Bridal</option>
                            <option>Timeless</option>

                        </select>

                    </div>

                </div>

                <div class="form-row">

                    <div class="form-group">

                        <label for="theme">Aesthetic / Theme</label>

                        <input type="text"
                               id="theme"
                               name="theme"
                               maxlength="100"
                               placeholder="e.g. Parisian Romance">

                    </div>

                    <div class="form-group">

                        <label for="collectionColor">
                            Signature Colour
                        </label>

                        <input type="color"
                               id="collectionColor"
                               name="primaryColor"
                               value="#701c35"
                               data-color-target="collectionHex">

                        <small id="collectionHex"></small>

                    </div>

                </div>

                <div class="form-group">

                    <label for="collectionDescription">
                        Collection Story
                    </label>

                    <textarea id="collectionDescription"
                              name="description"
                              maxlength="1000"
                              placeholder="Describe the inspiration behind your collection..."
                              data-counter="collectionCounter"></textarea>

                    <small id="collectionCounter"></small>

                </div>

                <div class="form-actions">

                    <button type="submit"
                            class="btn btn-primary">

                        Create Collection

                    </button>

                    <button type="reset"
                            class="btn btn-outline">

                        Reset

                    </button>

                </div>

            </form>

        </section>

        <section style="margin-top: 70px;">

            <div class="section-heading">

                <span class="eyebrow">
                    THE FASHION ARCHIVES
                </span>

                <h2>Your Collections</h2>

                <p>A curated library of your creative visions.</p>

            </div>

            <c:choose>

                <c:when test="${empty collections}">

                    <div class="empty-state">

                        <h3>Your story begins here.</h3>

                        <p>
                            Create your first collection
                            and give your imagination a home.
                        </p>

                    </div>

                </c:when>

                <c:otherwise>

                    <div class="card-grid">

                        <c:forEach var="collection"
                                   items="${collections}">

                            <article class="card">

                                <div style="
                                    height: 140px;
                                    background: ${collection.primaryColor};
                                    display: flex;
                                    justify-content: center;
                                    align-items: center;
                                    color: white;
                                    font-size: 35px;
                                    margin-bottom: 20px;">

                                    &#10023;

                                </div>

                                <span class="badge">
                                    <c:out value="${collection.season}"/>
                                </span>

                                <h3 style="margin-top: 15px;">

                                    <c:out value="${collection.name}"/>

                                </h3>

                                <p>

                                    <strong>Theme:</strong>

                                    <c:out value="${collection.theme}"/>

                                </p>

                                <p style="margin-top: 12px;">

                                    <c:out value="${collection.description}"/>

                                </p>

                                <details style="margin-top: 20px;">

                                    <summary style="
                                        cursor: pointer;
                                        color: var(--burgundy);">

                                        Edit Collection

                                    </summary>

                                    <form method="post"
                                          action="${pageContext.request.contextPath}/collections"
                                          style="margin-top: 20px;">

                                        <input type="hidden"
                                               name="id"
                                               value="${collection.id}">

                                        <div class="form-group">

                                            <label>Collection Name</label>

                                            <input type="text"
                                                   name="name"
                                                   maxlength="100"
                                                   value="<c:out value='${collection.name}'/>"
                                                   required>

                                        </div>

                                        <div class="form-group">

                                            <label>Season</label>

                                            <input type="text"
                                                   name="season"
                                                   value="<c:out value='${collection.season}'/>">

                                        </div>

                                        <div class="form-group">

                                            <label>Theme</label>

                                            <input type="text"
                                                   name="theme"
                                                   value="<c:out value='${collection.theme}'/>">

                                        </div>

                                        <div class="form-group">

                                            <label>Signature Colour</label>

                                            <input type="color"
                                                   name="primaryColor"
                                                   value="<c:out value='${collection.primaryColor}'/>">

                                        </div>

                                        <div class="form-group">

                                            <label>Description</label>

                                            <textarea name="description"
                                                      maxlength="1000"><c:out value="${collection.description}"/></textarea>

                                        </div>

                                        <button type="submit"
                                                class="btn btn-primary btn-small">

                                            Save Changes

                                        </button>

                                    </form>

                                </details>

                                <div class="card-actions">

                                    <form method="post"
                                          action="${pageContext.request.contextPath}/collections"
                                          data-confirm="Delete this collection?">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="id"
                                               value="${collection.id}">

                                        <button type="submit"
                                                class="btn btn-danger btn-small">

                                            Delete Collection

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

</body>

</html>