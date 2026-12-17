/* =========================================
   THE ATELIER — FABRIC ARCHIVE ENGINE
   ========================================= */

document.addEventListener("DOMContentLoaded", function () {

    const search = document.getElementById("fabricSearch");

    const season = document.getElementById("seasonFilter");

    const clear = document.getElementById("clearFilters");

    const count = document.getElementById("fabricCount");

    const empty = document.getElementById("noFabrics");

    const cards = document.querySelectorAll(".fabric-card");

    if (!search || !season || !clear || !count || !empty) {
        return;
    }

    /* INITIALISE FABRIC TEXTURES */

    const textureTypes = [

        "silk",
        "satin",
        "linen",
        "cotton",
        "velvet",
        "denim",
        "lace",
        "chiffon",
        "organza",
        "wool",
        "tweed"

    ];

    document.querySelectorAll(".fabric-sample")
        .forEach(sample => {

            const name = sample.dataset.fabric.toLowerCase();

            const color = sample.dataset.color;

            const texture = textureTypes.find(
                type => name.includes(type)
            );

            sample.dataset.texture = texture || "woven";

            if (color && CSS.supports("color", color)) {

                sample.style.backgroundColor = color;

            }

        });


    /* SEARCH AND FILTER */

    function filterFabrics() {

        const query = search.value.trim().toLowerCase();

        const selectedSeason = season.value.toLowerCase();

        let visible = 0;

        cards.forEach(card => {

            const content = card.textContent.toLowerCase();

            const fabricSeason =
                card.dataset.season.toLowerCase();

            const matchesSearch =
                content.includes(query);

            const matchesSeason =

                selectedSeason === "" ||

                fabricSeason.includes(selectedSeason) ||

                /all|year.round|every season|throughout the year/
                    .test(fabricSeason) ||

                (selectedSeason === "autumn" &&
                    fabricSeason.includes("fall"));

            const show = matchesSearch && matchesSeason;

            card.hidden = !show;

            if (show) {

                visible++;

            }

        });

        count.textContent =

            "Showing " + visible + " of " +

            cards.length + " fabrics";

        empty.hidden = visible !== 0;

    }


    /* EVENT LISTENERS */

    search.addEventListener("input", filterFabrics);

    season.addEventListener("change", filterFabrics);

    clear.addEventListener("click", function () {

        search.value = "";

        season.value = "";

        filterFabrics();

    });

    filterFabrics();

});