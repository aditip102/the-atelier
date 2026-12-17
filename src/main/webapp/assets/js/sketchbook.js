/* ========================================
   THE ATELIER — SKETCHBOOK INTERACTIONS
======================================== */

document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("sketchForm");

    const sketchId = document.getElementById("sketchId");

    const title = document.getElementById("sketchTitle");

    const content = document.getElementById("sketchContent");

    const category = document.getElementById("sketchCategory");

    const status = document.getElementById("sketchStatus");

    const counter = document.getElementById("characterCount");

    const editorHeading = document.getElementById("editorHeading");

    const saveButton = document.getElementById("saveSketchButton");

    const resetButton = document.getElementById("resetSketchButton");

    const search = document.getElementById("journalSearch");

    const categoryFilter = document.getElementById("categoryFilter");

    const statusFilter = document.getElementById("statusFilter");

    const emptyState = document.getElementById("journalEmpty");

    const emptyHeading = document.getElementById("emptyHeading");

    const emptyMessage = document.getElementById("emptyMessage");

    const emptyAction = document.getElementById("emptyAction");

    const cards = Array.from(
        document.querySelectorAll(".journal-card")
    );


    /* CHARACTER COUNTER */

    function updateCounter() {

        counter.textContent =
            content.value.length + " / 10000 characters";

    }

    content.addEventListener("input", updateCounter);


    /* JOURNAL STATISTICS */

    function updateStatistics() {

        const drafts = cards.filter(
            card => card.dataset.status === "Draft"
        ).length;

        const inProgress = cards.filter(
            card => card.dataset.status === "In Progress"
        ).length;

        const completed = cards.filter(
            card => card.dataset.status === "Completed"
        ).length;

        document.getElementById("totalCount").textContent =
            cards.length;

        document.getElementById("draftCount").textContent =
            drafts;

        document.getElementById("progressCount").textContent =
            inProgress;

        document.getElementById("completedCount").textContent =
            completed;

    }


    /* SEARCH AND FILTER */

    function filterSketches() {

        const query = search.value.trim().toLowerCase();

        const selectedCategory = categoryFilter.value;

        const selectedStatus = statusFilter.value;

        let visible = 0;

        cards.forEach(function (card) {

            const cardTitle = card.querySelector(
                ".journal-card-title"
            ).textContent.toLowerCase();

            const cardContent = card.querySelector(
                ".journal-card-content"
            ).textContent.toLowerCase();

            const cardCategory = card.dataset.category;

            const cardStatus = card.dataset.status;

            const matchesSearch =
                cardTitle.includes(query) ||
                cardContent.includes(query) ||
                cardCategory.toLowerCase().includes(query);

            const matchesCategory =
                selectedCategory === "all" ||
                cardCategory === selectedCategory;

            const matchesStatus =
                selectedStatus === "all" ||
                cardStatus === selectedStatus;

            const show =
                matchesSearch &&
                matchesCategory &&
                matchesStatus;

            card.hidden = !show;

            if (show) {

                visible++;

            }

        });

        document.getElementById("visibleCount").textContent =
            visible + (visible === 1 ? " entry" : " entries");

        emptyState.hidden = visible !== 0;

        if (cards.length === 0) {

            emptyHeading.textContent =
                "A beautiful blank page.";

            emptyMessage.textContent =
                "Your next great idea starts here.";

            emptyAction.textContent =
                "Begin Writing";

        } else {

            emptyHeading.textContent =
                "No matching ideas.";

            emptyMessage.textContent =
                "Try another search or change your filters.";

            emptyAction.textContent =
                "Clear Filters";

        }

    }

    search.addEventListener("input", filterSketches);

    categoryFilter.addEventListener("change", filterSketches);

    statusFilter.addEventListener("change", filterSketches);


    /* SCROLL TO EDITOR */

    function openEditor() {

        document.getElementById("journalEditor")
            .scrollIntoView({

                behavior: "smooth",
                block: "start"

            });

        title.focus({

            preventScroll: true

        });

    }


    /* RESET FORM */

    function resetEditor() {

        form.reset();

        sketchId.value = "";

        editorHeading.textContent =
            "A New Idea";

        saveButton.textContent =
            "Save to Sketchbook";

        resetButton.textContent =
            "Clear";

        updateCounter();

    }

    resetButton.addEventListener("click", function () {

        resetEditor();

    });


    /* EDIT EXISTING ENTRY */

    document.querySelectorAll(".edit-sketch")
        .forEach(function (button) {

            button.addEventListener("click", function () {

                const card = button.closest(".journal-card");

                sketchId.value = card.dataset.id;

                title.value = card.querySelector(
                    ".journal-card-title"
                ).textContent.trim();

                content.value = card.querySelector(
                    ".journal-card-content"
                ).textContent;

                category.value = card.dataset.category;

                status.value = card.dataset.status;

                editorHeading.textContent =
                    "Revisit Your Idea";

                saveButton.textContent =
                    "Update Journal Entry";

                resetButton.textContent =
                    "Cancel Editing";

                updateCounter();

                openEditor();

            });

        });


    /* DELETE CONFIRMATION */

    document.querySelectorAll(".delete-sketch-form")
        .forEach(function (deleteForm) {

            deleteForm.addEventListener("submit", function (event) {

                const confirmed = window.confirm(
                    "Are you sure you want to delete this journal entry?"
                );

                if (!confirmed) {

                    event.preventDefault();

                }

            });

        });


    /* EMPTY STATE ACTION */

    emptyAction.addEventListener("click", function () {

        if (cards.length === 0) {

            openEditor();

        } else {

            search.value = "";

            categoryFilter.value = "all";

            statusFilter.value = "all";

            filterSketches();

        }

    });


    /* FORM VALIDATION */

    form.addEventListener("submit", function (event) {

        if (!title.value.trim()) {

            event.preventDefault();

            alert("Please give your idea a title.");

            title.focus();

            return;

        }

        title.value = title.value.trim();

        saveButton.disabled = true;

        saveButton.textContent = "Saving...";

    });


    /* INITIALISE */

    updateCounter();

    updateStatistics();

    filterSketches();

});