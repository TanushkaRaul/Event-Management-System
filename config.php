<?php
// Database connection
$servername = "localhost";  //localhot
$username   = "root";       //root
$password   = "";        //""   
$dbname     = "mydatabase1";   //mtdatabase1

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Image upload folder
$uploadDir = __DIR__ . "/uploads/";   // Absolute path
$uploadUrl = "uploads/";              // Relative path for DB

if (!file_exists($uploadDir)) {
    mkdir($uploadDir, 0777, true);
}
$conn->query("SET interactive_timeout=28800");
$conn->query("SET wait_timeout=28800");
$conn->query("SET session wait_timeout=28800");
$conn->query("SET session interactive_timeout=28800");
?>
