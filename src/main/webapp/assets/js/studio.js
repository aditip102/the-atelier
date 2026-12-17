/* =========================================
   THE ATELIER — INTERACTIVE DESIGN ENGINE
   ========================================= */

const silhouettes = {

    gown: {

        shape: `M125 78
                Q150 110 175 78
                L190 120
                L168 180
                Q210 260 265 390
                Q150 420 35 390
                Q90 260 132 180
                L110 120 Z`,

        details: `M132 180 Q150 190 168 180
                  M145 195 Q110 300 85 390
                  M155 195 Q190 300 215 390
                  M150 195 L150 405`

    },

    dress: {

        shape: `M125 78
                Q150 105 175 78
                L185 120
                L165 175
                L210 285
                Q150 305 90 285
                L135 175
                L115 120 Z`,

        details: `M135 175 Q150 183 165 175
                  M145 190 L125 285
                  M155 190 L175 285`

    },

    blazer: {

        shape: `M120 78
                L95 90
                L65 195
                L90 205
                L115 140
                L110 240
                L190 240
                L185 140
                L210 205
                L235 195
                L205 90
                L180 78
                L150 130 Z`,

        details: `M120 78 L135 125 L150 155
                  L165 125 L180 78
                  M150 155 V240
                  M120 200 H140
                  M160 200 H180`

    },

    skirt: {

        shape: `M130 175
                L170 175
                Q195 230 225 320
                Q150 340 75 320
                Q105 230 130 175 Z`,

        details: `M130 185 H170
                  M140 190 L115 320
                  M150 190 V330
                  M160 190 L185 320`

    },

    blouse: {

        shape: `M125 78
                Q150 105 175 78
                L210 100
                L225 160
                L190 175
                L180 140
                L185 205
                Q150 220 115 205
                L120 140
                L110 175
                L75 160
                L90 100 Z`,

        details: `M150 105 V210
                  M125 78 Q150 125 175 78`

    },

    trousers: {

        shape: `M120 175
                L180 175
                L205 390
                L155 390
                L150 250
                L145 390
                L95 390 Z`,

        details: `M120 185 H180
                  M150 185 V250
                  M130 200 L120 390
                  M170 200 L180 390`

    }

};


document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("designForm");

    if (!form) return;

    form.addEventListener("input", updateDesign);

    form.addEventListener("change", updateDesign);

    form.addEventListener("reset", function () {

        setTimeout(updateDesign, 0);

    });

    updateDesign();

});


function updateDesign() {

    const name = document.getElementById("designName").value;

    const garment = document.getElementById("garment");

    const primary = document.getElementById("primaryColor").value;

    const accent = document.getElementById("accentColor").value;

    const fabric = document.getElementById("fabric").value;

    const pattern = document.getElementById("pattern").value;

    const occasion = document.getElementById("occasion").value;

    const silhouette = silhouettes[garment.value];

    const shape = document.getElementById("garmentShape");

    const details = document.getElementById("garmentDetails");

    const patternLayer = document.getElementById("patternLayer");

    const shineLayer = document.getElementById("shineLayer");


    /* UPDATE SILHOUETTE */

    shape.setAttribute("d", silhouette.shape);

    details.setAttribute("d", silhouette.details);

    patternLayer.setAttribute("d", silhouette.shape);

    shineLayer.setAttribute("d", silhouette.shape);


    /* UPDATE COLOURS */

    shape.setAttribute("fill", primary);

    shape.setAttribute("stroke", accent);

    details.setAttribute("stroke", accent);

    document.querySelectorAll(".pattern-accent")
        .forEach(element => {

            element.setAttribute("stroke", accent);

        });

    document.querySelectorAll(".pattern-fill")
        .forEach(element => {

            element.setAttribute("fill", accent);

        });


    /* UPDATE PATTERN */

    if (pattern === "solid") {

        patternLayer.setAttribute("fill", "none");

    } else {

        patternLayer.setAttribute(
            "fill",
            "url(#" + pattern + ")"
        );

    }


    /* SIMULATE FABRIC APPEARANCE */

    shape.setAttribute("opacity", "1");

    switch (fabric) {

        case "Silk":
            shineLayer.setAttribute("opacity", "0.35");
            break;

        case "Satin":
            shineLayer.setAttribute("opacity", "0.65");
            break;

        case "Velvet":
            shineLayer.setAttribute("opacity", "0.08");
            break;

        case "Chiffon":
        case "Organza":
            shape.setAttribute("opacity", "0.65");
            shineLayer.setAttribute("opacity", "0.1");
            break;

        default:
            shineLayer.setAttribute("opacity", "0.03");

    }


    /* UPDATE PREVIEW INFORMATION */

    document.getElementById("previewTitle").textContent =
        name.trim() || "Untitled Creation";

    document.getElementById("previewGarment").textContent =
        garment.options[garment.selectedIndex].text;

    document.getElementById("previewFabric").textContent =
        fabric;

    document.getElementById("previewOccasion").textContent =
        occasion;

    document.getElementById("primaryHex").textContent =
        primary.toUpperCase();

    document.getElementById("accentHex").textContent =
        accent.toUpperCase();

    document.getElementById("notesCounter").textContent =
        document.getElementById("description").value.length
        + " characters";

}