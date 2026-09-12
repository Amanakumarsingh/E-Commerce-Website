// Custom JavaScript using jQuery

$(document).ready(function() {
    // Auto hide alerts after 3 seconds
    setTimeout(function() {
        $(".alert").fadeOut("slow");
    }, 3000);

    // Simple tooltip initialization if needed
    $('[data-bs-toggle="tooltip"]').tooltip();
});
