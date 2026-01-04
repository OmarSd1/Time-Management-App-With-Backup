<?php
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

$DB_HOST = "fdb1033.awardspace.net";
$DB_USER = "4652471_productsdb";
$DB_PASS = "OsGx@20046";
$DB_NAME = "4652471_productsdb";

$conn = new mysqli($DB_HOST, $DB_USER, $DB_PASS, $DB_NAME);
$conn->set_charset("utf8mb4");
