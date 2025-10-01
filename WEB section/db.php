<?php
$servername = "localhost";
$username = "root";   // default for XAMPP
$password = "";       // default password is empty
$dbname = "path_of_exile2";  // your DB name

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
