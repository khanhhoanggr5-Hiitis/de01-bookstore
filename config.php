<?php
$db_host = getenv('DB_HOST') ?: 'sql.ten-hosting.com'; // Đổi thành host MySQL của hosting
$db_name = getenv('DB_NAME') ?: 'ten_database_cua_ban';
$db_user = getenv('DB_USER') ?: 'ten_user_mysql';
$db_pass = getenv('DB_PASS') ?: 'mat_khau_mysql';

$conn = new mysqli($db_host, $db_user, $db_pass, $db_name);
if ($conn->connect_error) {
    die("Ket noi CSDL that bai: " . $conn->connect_error);
}
$conn->set_charset("utf8mb4");
?>