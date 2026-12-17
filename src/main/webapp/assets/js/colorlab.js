/* =========================================
   THE ATELIER — COLOUR HARMONY ENGINE
   ========================================= */

document.addEventListener("DOMContentLoaded", function () {

    const baseColor = document.getElementById("baseColor");
    const harmony = document.getElementById("harmony");

    if (!baseColor || !harmony) return;

    document.getElementById("generatePalette")
        .addEventListener("click", generatePalette);

    document.getElementById("randomPalette")
        .addEventListener("click", generateRandomPalette);

    baseColor.addEventListener("input", generatePalette);

    harmony.addEventListener("change", generatePalette);

    for (let i = 1; i <= 5; i++) {

        const input = document.getElementById("color" + i);

        input.addEventListener("input", function () {

            updateSwatch(i, input.value);

        });

    }

    document.querySelectorAll(".copy-color")
        .forEach(button => {

            button.addEventListener("click", function () {

                copyColor(Number(button.dataset.index));

            });

        });

    generatePalette();

});


/* HEX TO HSL */

function hexToHSL(hex) {

    const r = parseInt(hex.substring(1, 3), 16) / 255;
    const g = parseInt(hex.substring(3, 5), 16) / 255;
    const b = parseInt(hex.substring(5, 7), 16) / 255;

    const max = Math.max(r, g, b);
    const min = Math.min(r, g, b);

    let h = 0;
    let s = 0;

    const l = (max + min) / 2;

    if (max !== min) {

        const d = max - min;

        s = l > 0.5
            ? d / (2 - max - min)
            : d / (max + min);

        switch (max) {

            case r:
                h = (g - b) / d + (g < b ? 6 : 0);
                break;

            case g:
                h = (b - r) / d + 2;
                break;

            case b:
                h = (r - g) / d + 4;
                break;

        }

        h *= 60;

    }

    return {
        h: h,
        s: s * 100,
        l: l * 100
    };

}


/* HSL TO HEX */

function hslToHex(h, s, l) {

    h = ((h % 360) + 360) % 360;

    s = Math.max(0, Math.min(100, s)) / 100;

    l = Math.max(0, Math.min(100, l)) / 100;

    const a = s * Math.min(l, 1 - l);

    function channel(n) {

        const k = (n + h / 30) % 12;

        const color = l - a *
            Math.max(-1, Math.min(k - 3, 9 - k, 1));

        return Math.round(255 * color)
            .toString(16)
            .padStart(2, "0");

    }

    return "#" + channel(0) + channel(8) + channel(4);

}


/* GENERATE COLOUR PALETTE */

function generatePalette() {

    const base = document.getElementById("baseColor").value;

    const harmony = document.getElementById("harmony").value;

    const {h, s, l} = hexToHSL(base);

    let colors = [];

    let description = "";

    switch (harmony) {

        case "analogous":

            colors = [

                hslToHex(h - 40, s, l + 12),

                hslToHex(h - 20, s, l + 6),

                base,

                hslToHex(h + 20, s, l),

                hslToHex(h + 40, s, l + 15)

            ];

            description =
                "Neighbouring hues for a soft and harmonious colour story.";

            break;


        case "complementary":

            colors = [

                hslToHex(h, s, l - 12),

                base,

                hslToHex(h, s - 15, l + 30),

                hslToHex(h + 180, s, l),

                hslToHex(h + 180, s - 10, l + 25)

            ];

            description =
                "Opposing hues create dramatic and elegant contrast.";

            break;


        case "monochromatic":

            colors = [

                hslToHex(h, s, 15),

                hslToHex(h, s, 30),

                base,

                hslToHex(h, s, 65),

                hslToHex(h, s, 85)

            ];

            description =
                "One hue, explored through five tonal expressions.";

            break;


        case "triadic":

            colors = [

                base,

                hslToHex(h, s, l + 25),

                hslToHex(h + 120, s, l),

                hslToHex(h + 240, s, l),

                hslToHex(h + 240, s - 15, l + 25)

            ];

            description =
                "Three evenly spaced hues for a balanced, expressive palette.";

            break;


        case "split":

            colors = [

                base,

                hslToHex(h, s, l + 25),

                hslToHex(h + 150, s, l),

                hslToHex(h + 210, s, l),

                hslToHex(h + 210, s - 20, l + 30)

            ];

            description =
                "A softer alternative to traditional complementary contrast.";

            break;

    }

    colors.forEach((color, index) => {

        updateSwatch(index + 1, color);

    });

    document.getElementById("harmonyDescription")
        .textContent = description;

}


/* RANDOM PALETTE */

function generateRandomPalette() {

    const hue = Math.floor(Math.random() * 360);

    const saturation = 25 + Math.random() * 50;

    const lightness = 25 + Math.random() * 40;

    const color = hslToHex(hue, saturation, lightness);

    document.getElementById("baseColor").value = color;

    const harmony = document.getElementById("harmony");

    harmony.selectedIndex =
        Math.floor(Math.random() * harmony.options.length);

    generatePalette();

}


/* UPDATE SWATCH */

function updateSwatch(index, color) {

    const swatch = document.getElementById("swatch" + index);

    const hex = document.getElementById("hex" + index);

    const input = document.getElementById("color" + index);

    swatch.style.backgroundColor = color;

    hex.textContent = color.toUpperCase();

    input.value = color;

    swatch.style.color = getContrastColor(color);

}


/* READABLE TEXT COLOUR */

function getContrastColor(hex) {

    const channels = [

        parseInt(hex.substring(1, 3), 16),

        parseInt(hex.substring(3, 5), 16),

        parseInt(hex.substring(5, 7), 16)

    ].map(value => {

        value /= 255;

        return value <= 0.04045
            ? value / 12.92
            : Math.pow((value + 0.055) / 1.055, 2.4);

    });

    const luminance =
        0.2126 * channels[0] +
        0.7152 * channels[1] +
        0.0722 * channels[2];

    return luminance > 0.179
        ? "#000000"
        : "#FFFFFF";

}


/* COPY HEX CODE */

async function copyColor(index) {

    const color = document
        .getElementById("color" + index)
        .value.toUpperCase();

    const message = document.getElementById("copyMessage");

    try {

        await navigator.clipboard.writeText(color);

        message.textContent = color + " copied to clipboard!";

    } catch (error) {

        message.textContent =
            "Copy unavailable. Your colour code is " + color;

    }

}