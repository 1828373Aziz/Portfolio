<?php
include 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $name  = mysqli_real_escape_string($conn, htmlspecialchars(strip_tags($_POST['name'])));
    $email  = mysqli_real_escape_string($conn, htmlspecialchars(strip_tags($_POST['email'])));
    $message = mysqli_real_escape_string($conn, htmlspecialchars(strip_tags($_POST['message'])));

    if (empty($name) || empty($email) || empty($message)) {
        header("Location: index.php?status=error#contact");
        exit();
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        header("Location: index.php?status=error#contact");
        exit();
    }

    $sql = "INSERT INTO messages (name, email, message) VALUES ('$name', '$email', '$message')";

    if (mysqli_query($conn, $sql)) {
        header("Location: index.php?status=success#contact");
        exit();
    } else {
        header("Location: index.php?status=error#contact");
        exit();
    }
}
?>



