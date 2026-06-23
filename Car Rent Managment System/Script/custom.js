// ============================
// custom.js  —  CarRentSystem
// ============================

// Smooth scroll for same-page links
document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener("click", function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute("href"));
            if (target) target.scrollIntoView({ behavior: "smooth" });
        });
    });

    // Scroll-to-top button
    const btn = document.createElement("button");
    btn.id = "scrollTopBtn";
    btn.innerHTML = "↑";
    Object.assign(btn.style, {
        position: "fixed",
        bottom: "25px",
        right: "25px",
        padding: "10px 15px",
        border: "none",
        borderRadius: "50%",
        background: "#00ffae",
        color: "#000",
        fontWeight: "bold",
        cursor: "pointer",
        display: "none",
        zIndex: "999"
    });
    document.body.appendChild(btn);

    window.addEventListener("scroll", () => {
        btn.style.display = window.scrollY > 200 ? "block" : "none";
    });
    btn.addEventListener("click", () =>
        window.scrollTo({ top: 0, behavior: "smooth" })
    );
});
