function toggleMenu() {
    var navLinks = document.getElementById("nav-links");
    navLinks.classList.toggle("show");
}

function toggleTheme() {
    var body = document.body;
    var btn  = document.getElementById("theme-toggle");
    body.classList.toggle("light-mode");
    if (body.classList.contains("light-mode")) {
        btn.innerHTML = "&#9728;";
    } else {
        btn.innerHTML = "&#9790;";
    }
}