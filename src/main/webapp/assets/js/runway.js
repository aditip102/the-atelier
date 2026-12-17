document.addEventListener("DOMContentLoaded", function () {

    const cards = Array.from(
        document.querySelectorAll(".runway-card")
    );

    const search = document.getElementById("runwaySearch");
    const garmentFilter = document.getElementById("garmentFilter");
    const seasonFilter = document.getElementById("seasonFilter");
    const reset = document.getElementById("resetFilters");
    const count = document.getElementById("designCount");
    const noResults = document.getElementById("noResults");

    const modal = document.getElementById("designModal");
    const closeModal = document.getElementById("closeModal");

    /* VALIDATE COLOUR */

    function safeColor(color) {

        if (color && /^#[0-9a-fA-F]{6}$/.test(color)) {
            return color;
        }

        return "#B69B80";
    }

    /* GARMENT ILLUSTRATIONS */

    function createGarment(type, color) {

        type = (type || "").toLowerCase();
        color = safeColor(color);

        let shape = "";
        let details = "";

        if (type.includes("gown") || type.includes("dress")) {

            shape = `
                M120 45
                L145 65
                Q160 95 155 120
                L210 285
                Q125 315 40 285
                L95 120
                Q90 95 105 65 Z
            `;

            details = `
                M95 120 Q125 135 155 120
                M115 135 L85 285
                M135 135 L165 285
            `;

        } else if (
            type.includes("blazer") ||
            type.includes("jacket") ||
            type.includes("coat")
        ) {

            shape = `
                M90 50 L55 70 L20 165
                L55 180 L75 125 L70 260
                L180 260 L175 125 L195 180
                L230 165 L195 70 L160 50
                L125 75 Z
            `;

            details = `
                M90 50 L110 105 L95 125 L125 180
                M160 50 L140 105 L155 125 L125 180
                M125 180 L125 260
                M80 200 L110 200
                M140 200 L170 200
            `;

        } else if (
            type.includes("trouser") ||
            type.includes("pant") ||
            type.includes("jean")
        ) {

            shape = `
                M75 45 L175 45
                L195 290 L140 290
                L125 145 L110 290
                L55 290 Z
            `;

            details = `
                M75 65 L175 65
                M125 65 L125 145
                M85 70 Q90 100 65 110
                M165 70 Q160 100 185 110
            `;

        } else if (type.includes("skirt")) {

            shape = `
                M90 60 L160 60
                L220 270
                Q125 300 30 270 Z
            `;

            details = `
                M85 80 L165 80
                M105 80 L80 280
                M125 80 L125 285
                M145 80 L170 280
            `;

        } else if (
            type.includes("shirt") ||
            type.includes("top") ||
            type.includes("blouse")
        ) {

            shape = `
                M90 50 L45 75 L15 140
                L60 165 L80 125
                L75 255 L175 255
                L170 125 L190 165
                L235 140 L205 75
                L160 50 Q125 90 90 50 Z
            `;

            details = `
                M90 50 Q125 110 160 50
                M75 235 L175 235
            `;

        } else if (type.includes("saree") || type.includes("sari")) {

            shape = `
                M90 50 L155 50
                L170 115 L155 140
                L195 290 L55 290
                L90 140 L75 115 Z
            `;

            details = `
                M90 50 L170 115
                M80 85 L155 140
                M105 140 L85 290
                M125 140 L125 290
                M145 140 L165 290
            `;

        } else {

            /* Generic silhouette */

            shape = `
                M95 45 L155 45
                L175 100 L155 140
                L190 280 L60 280
                L95 140 L75 100 Z
            `;

            details = `
                M95 140 L155 140
                M125 140 L125 280
            `;
        }

        return `
            <svg viewBox="0 0 250 330"
                 xmlns="http://www.w3.org/2000/svg"
                 role="img"
                 aria-label="Fashion garment illustration">

                <path d="${shape}"
                      fill="${color}"
                      stroke="#40372e"
                      stroke-width="1.5"
                      stroke-linejoin="round"/>

                <path d="${details}"
                      fill="none"
                      stroke="#40372e"
                      stroke-opacity="0.35"
                      stroke-width="1.4"
                      stroke-linecap="round"/>

                <path d="${shape}"
                      fill="white"
                      opacity="0.05"/>

            </svg>
        `;
    }

    /* INITIALISE DESIGN CARDS */

    cards.forEach(function (card) {

        const color = safeColor(card.dataset.color);

        const illustration = card.querySelector(
            ".garment-illustration"
        );

        illustration.innerHTML = createGarment(
            card.dataset.garment,
            color
        );

        card.querySelector(".color-dot").style.backgroundColor =
            color;

        card.querySelector(".view-design")
            .addEventListener("click", function () {

                openDesign(card);

            });
    });

    /* CREATE FILTER OPTIONS */

    function populateFilter(select, property) {

        const values = [
            ...new Set(
                cards.map(card => card.dataset[property])
                    .filter(value => value && value.trim())
            )
        ].sort();

        values.forEach(function (value) {

            const option = document.createElement("option");

            option.value = value;
            option.textContent = value;

            select.appendChild(option);

        });
    }

    populateFilter(garmentFilter, "garment");
    populateFilter(seasonFilter, "season");

    /* SEARCH AND FILTER */

    function filterDesigns() {

        const query = search.value.trim().toLowerCase();

        const garment = garmentFilter.value;
        const season = seasonFilter.value;

        let visible = 0;

        cards.forEach(function (card) {

            const searchable = [
                card.dataset.name,
                card.dataset.garment,
                card.dataset.fabric,
                card.dataset.season,
                card.dataset.pattern
            ].join(" ").toLowerCase();

            const matchesSearch =
                searchable.includes(query);

            const matchesGarment =
                !garment || card.dataset.garment === garment;

            const matchesSeason =
                !season || card.dataset.season === season;

            const show =
                matchesSearch &&
                matchesGarment &&
                matchesSeason;

            card.hidden = !show;

            if (show) {
                visible++;
            }

        });

        count.textContent =
            visible + (visible === 1 ? " creation" : " creations");

        if (noResults) {
            noResults.hidden = visible !== 0;
        }
    }

    search.addEventListener("input", filterDesigns);

    garmentFilter.addEventListener("change", filterDesigns);

    seasonFilter.addEventListener("change", filterDesigns);

    reset.addEventListener("click", function () {

        search.value = "";
        garmentFilter.value = "";
        seasonFilter.value = "";

        filterDesigns();

    });

    /* DESIGN DETAILS MODAL */

    function setText(id, value) {

        document.getElementById(id).textContent =
            value && value.trim() ? value : "Not specified";

    }

    function openDesign(card) {

        setText("modalName", card.dataset.name);
        setText("modalGarment", card.dataset.garment);
        setText("modalFabric", card.dataset.fabric);
        setText("modalSeason", card.dataset.season);
        setText("modalPattern", card.dataset.pattern);
        setText("modalColor", card.dataset.color);

        setText(
            "modalNotes",
            card.dataset.notes || "No design notes added yet."
        );

        document.getElementById("modalArt").innerHTML =
            createGarment(
                card.dataset.garment,
                card.dataset.color
            );

        modal.showModal();
    }

    closeModal.addEventListener("click", function () {

        modal.close();

    });

    modal.addEventListener("click", function (event) {

        if (event.target === modal) {
            modal.close();
        }

    });

    filterDesigns();

});