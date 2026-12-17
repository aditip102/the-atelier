/* =========================================
   THE ATELIER
   Shared Website Interactions
   ========================================= */

document.addEventListener("DOMContentLoaded", function () {

    highlightActiveNavigation();
    setupDeleteConfirmation();
    setupColorInputs();
    setupCharacterCounters();

});


/* ACTIVE NAVIGATION */

function highlightActiveNavigation() {

    const currentPath = window.location.pathname;

    document.querySelectorAll(".navbar a").forEach(link => {

        const linkPath = new URL(link.href).pathname;

        if (linkPath === currentPath) {

            link.classList.add("active");
            link.setAttribute("aria-current", "page");

        }

    });

}


/* DELETE CONFIRMATION */

function setupDeleteConfirmation() {

    document.querySelectorAll("form[data-confirm]")
        .forEach(form => {

            form.addEventListener("submit", function (event) {

                const message =
                    form.dataset.confirm ||
                    "Are you sure you want to delete this creation?";

                if (!window.confirm(message)) {

                    event.preventDefault();

                }

            });

        });

}


/* LIVE COLOUR VALUES */

function setupColorInputs() {

    document.querySelectorAll('input[type="color"]')
        .forEach(input => {

            function updateColor() {

                const targetId = input.dataset.colorTarget;

                if (!targetId) return;

                const target = document.getElementById(targetId);

                if (target) {

                    target.textContent = input.value.toUpperCase();

                }

            }

            input.addEventListener("input", updateColor);

            updateColor();

        });

}


/* CHARACTER COUNTERS */

function setupCharacterCounters() {

    document.querySelectorAll("textarea[data-counter]")
        .forEach(textarea => {

            const counter = document.getElementById(
                textarea.dataset.counter
            );

            if (!counter) return;

            function updateCounter() {

                counter.textContent =
                    textarea.value.length + " characters";

            }

            textarea.addEventListener("input", updateCounter);

            updateCounter();

        });

}