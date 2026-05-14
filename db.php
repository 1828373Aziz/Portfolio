<?php
$host   = "localhost:3308";
$user   = "root";
$pass   = "";
$dbname = "lab_db";

try {
    $conn = new mysqli($host, $user, $pass, $dbname);

    if ($conn->connect_error) {
        die("Connection failed: " . $conn->connect_error);
    }
} catch (mysqli_sql_exception $e) {
    die("Error connecting to database: " . $e->getMessage());
}
?>
