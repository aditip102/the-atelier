/* =========================================
   THE ATELIER — MOODBOARD ENGINE
========================================= */

document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("moodboardForm");

    if (!form) return;

    const boardId = document.getElementById("boardId");
    const boardName = document.getElementById("boardName");
    const boardTheme = document.getElementById("boardTheme");
    const boardPattern = document.getElementById("boardPattern");
    const boardDescription = document.getElementById("boardDescription");
    const boardData = document.getElementById("boardData");
    const canvas = document.getElementById("boardCanvas");

    const colors = [];

    for (let i = 1; i <= 5; i++) {
        colors.push(document.getElementById("mbColor" + i));
    }

    /* AESTHETIC PRESETS */

    const presets = {

        "Old Money": {
            colors: [
                "#632B35",
                "#E8DCC8",
                "#B59B72",
                "#30352C",
                "#F6F1E8"
            ],
            pattern: "stripes"
        },

        "Dark Academia": {
            colors: [
                "#392820",
                "#C5B69A",
                "#8D7755",
                "#282A24",
                "#E9DFCD"
            ],
            pattern: "checks"
        },

        "Coquette": {
            colors: [
                "#C98B9B",
                "#F7DCE4",
                "#D7B8A4",
                "#884C60",
                "#FFF5F4"
            ],
            pattern: "dots"
        },

        "Quiet Luxury": {
            colors: [
                "#82725E",
                "#D6CCBB",
                "#B9A68A",
                "#44423C",
                "#F4F0E8"
            ],
            pattern: "linen"
        },

        "Parisian Chic": {
            colors: [
                "#782D3A",
                "#E5D8C5",
                "#B59C76",
                "#242424",
                "#F8F5ED"
            ],
            pattern: "stripes"
        },

        "Vintage Romance": {
            colors: [
                "#A06C78",
                "#E4C9C2",
                "#B7A085",
                "#6B4A50",
                "#F4E9DC"
            ],
            pattern: "dots"
        },

        "Earthy Minimalism": {
            colors: [
                "#8A624B",
                "#D5C5AD",
                "#A3A58B",
                "#4B5142",
                "#F0E9DD"
            ],
            pattern: "linen"
        },

        "Midnight Glamour": {
            colors: [
                "#4A234D",
                "#B3A2BC",
                "#C5A66C",
                "#171725",
                "#EEE7F0"
            ],
            pattern: "silk"
        }

    };

    /* TEXT CONTRAST */

    function contrastColor(hex) {

        const r = parseInt(hex.substring(1, 3), 16);
        const g = parseInt(hex.substring(3, 5), 16);
        const b = parseInt(hex.substring(5, 7), 16);

        const brightness =
            (r * 299 + g * 587 + b * 114) / 1000;

        return brightness > 150
            ? "#302923"
            : "#FFFFFF";

    }

    /* APPLY AESTHETIC */

    function applyPreset(theme) {

        const preset = presets[theme];

        if (!preset) return;

        colors.forEach(function (input, index) {

            input.value = preset.colors[index];

        });

        boardPattern.value = preset.pattern;

        updateBoard();

    }

    /* PATTERN ENGINE */

    function updatePattern() {

        const pattern = document.getElementById("previewPattern");

        const c1 = colors[0].value;
        const c2 = colors[1].value;
        const c3 = colors[2].value;

        pattern.style.background = c2;
        pattern.style.backgroundSize = "auto";

        switch (boardPattern.value) {

            case "linen":

                pattern.style.backgroundImage =
                    "repeating-linear-gradient(0deg, transparent 0 3px, " +
                    c1 + "22 3px 4px)," +
                    "repeating-linear-gradient(90deg, transparent 0 3px, " +
                    c1 + "22 3px 4px)";

                break;

            case "stripes":

                pattern.style.background =
                    `repeating-linear-gradient(
                        90deg,
                        ${c1} 0px,
                        ${c1} 10px,
                        ${c2} 10px,
                        ${c2} 20px
                    )`;

                break;

            case "checks":

                pattern.style.backgroundImage =
                    `conic-gradient(
                        ${c1} 25%,
                        ${c2} 0 50%,
                        ${c1} 0 75%,
                        ${c2} 0
                    )`;

                pattern.style.backgroundSize = "30px 30px";

                break;

            case "dots":

                pattern.style.backgroundImage =
                    `radial-gradient(
                        ${c1} 20%,
                        transparent 22%
                    )`;

                pattern.style.backgroundSize = "20px 20px";

                break;

            case "silk":

                pattern.style.background =
                    `linear-gradient(
                        135deg,
                        ${c1},
                        ${c3},
                        ${c2},
                        ${c1}
                    )`;

                break;

            case "solid":

                pattern.style.background = c1;

                break;

        }

    }

    /* LIVE PREVIEW */

    function updateBoard() {

        document.getElementById("previewBoardName").textContent =
            boardName.value.trim() || "Untitled Moodboard";

        document.getElementById("previewBoardTheme").textContent =
            boardTheme.value;

        document.getElementById("previewBoardNotes").textContent =
            boardDescription.value.trim() ||
            "A little inspiration goes a long way.";

        colors.forEach(function (input, index) {

            const hex = input.value.toUpperCase();

            canvas.style.setProperty(
                "--c" + (index + 1),
                hex
            );

            const swatch = document.getElementById(
                "swatch" + (index + 1)
            );

            swatch.style.backgroundColor = hex;
            swatch.style.color = contrastColor(hex);
            swatch.textContent = hex;

        });

        canvas.style.color =
            contrastColor(colors[4].value);

        document.querySelector(".mb-art-one").style.color =
            contrastColor(colors[1].value);

        document.querySelector(".mb-art-two").style.color =
            contrastColor(colors[2].value);

        document.querySelector(".mb-art-three").style.color =
            contrastColor(colors[3].value);

        updatePattern();

        /* SAVE VISUAL CONFIGURATION AS JSON */

        boardData.value = JSON.stringify({

            colors: colors.map(function (input) {
                return input.value;
            }),

            pattern: boardPattern.value

        });

    }

    /* EVENT LISTENERS */

    boardName.addEventListener("input", updateBoard);

    boardDescription.addEventListener("input", updateBoard);

    boardPattern.addEventListener("change", updateBoard);

    boardTheme.addEventListener("change", function () {

        applyPreset(boardTheme.value);

        updateBoard();

    });

    colors.forEach(function (input) {

        input.addEventListener("input", function () {

            boardTheme.value = "Custom";

            updateBoard();

        });

    });

    /* RANDOM MOODBOARD */

    document.getElementById("randomBoard")
        .addEventListener("click", function () {

            const themes = Object.keys(presets);

            const theme = themes[
                Math.floor(Math.random() * themes.length)
                ];

            const names = [

                "Letters from Paris",
                "The Golden Hour",
                "A Quiet Afternoon",
                "Midnight in Milan",
                "Velvet Memories",
                "An Autumn Affair",
                "The Art of Elegance",
                "Somewhere in Florence",
                "Sunday in Silk",
                "A Beautiful Beginning"

            ];

            boardTheme.value = theme;

            boardName.value = names[
                Math.floor(Math.random() * names.length)
                ];

            applyPreset(theme);

            updateBoard();

        });

    /* RESET */

    document.getElementById("resetBoard")
        .addEventListener("click", function () {

            form.reset();

            boardId.value = "";

            boardTheme.value = "Old Money";

            document.getElementById("saveBoard").textContent =
                "Save Moodboard";

            applyPreset("Old Money");

            updateBoard();

        });

    /* VALIDATE SAVED CONFIGURATION */

    function readBoardData(rawData) {

        try {

            const data = JSON.parse(rawData);

            if (!data ||
                !Array.isArray(data.colors) ||
                data.colors.length !== 5) {

                return null;

            }

            const valid = data.colors.every(function (color) {

                return typeof color === "string" &&
                    /^#[0-9a-fA-F]{6}$/.test(color);

            });

            if (!valid) return null;

            return data;

        } catch (error) {

            return null;

        }

    }

    /* DISPLAY SAVED MOODBOARDS */

    document.querySelectorAll(".mb-saved-card")
        .forEach(function (card) {

            const data = readBoardData(card.dataset.board);

            const palette = data
                ? data.colors
                : presets["Old Money"].colors;

            const swatches = card.querySelectorAll(
                ".mb-saved-palette > div"
            );

            swatches.forEach(function (swatch, index) {

                swatch.style.backgroundColor =
                    palette[index];

            });

            /* EDIT MOODBOARD */

            card.querySelector(".mb-edit")
                .addEventListener("click", function () {

                    boardId.value = card.dataset.id;

                    boardName.value = card.dataset.name;

                    boardDescription.value =
                        card.dataset.description || "";

                    const theme = card.dataset.theme;

                    boardTheme.value =
                        presets[theme] ? theme : "Custom";

                    applyPreset(boardTheme.value);

                    if (data) {

                        colors.forEach(function (input, index) {

                            input.value = data.colors[index];

                        });

                        const patterns = [

                            "linen",
                            "stripes",
                            "checks",
                            "dots",
                            "silk",
                            "solid"

                        ];

                        boardPattern.value =
                            patterns.includes(data.pattern)
                                ? data.pattern
                                : "linen";

                    }

                    document.getElementById("saveBoard")
                        .textContent = "Update Moodboard";

                    updateBoard();

                    form.scrollIntoView({

                        behavior: "smooth",
                        block: "center"

                    });

                });

        });

    /* DELETE CONFIRMATION */

    document.querySelectorAll(".mb-delete-form")
        .forEach(function (deleteForm) {

            deleteForm.addEventListener("submit", function (event) {

                if (!confirm("Delete this moodboard permanently?")) {

                    event.preventDefault();

                }

            });

        });

    /* FORM SUBMISSION */

    form.addEventListener("submit", function (event) {

        if (!boardName.value.trim()) {

            event.preventDefault();

            alert("Please enter a moodboard name.");

            boardName.focus();

            return;

        }

        updateBoard();

    });

    /* INITIALISE */

    applyPreset("Old Money");

    updateBoard();

});