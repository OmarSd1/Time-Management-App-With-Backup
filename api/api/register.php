<?php
require "_helpers.php";
require "config.php";

require_post();
$d = read_json();

$email = strtolower(trim($d["email"] ?? ""));
$pass  = $d["password"] ?? "";

if (!$email || !$pass) respond(400, ["error" => "Missing data"]);
if (!filter_var($email, FILTER_VALIDATE_EMAIL))
  respond(400, ["error" => "Invalid email"]);

$hash = password_hash($pass, PASSWORD_DEFAULT);

try {
  $st = $conn->prepare("INSERT INTO users (email, password_hash) VALUES (?,?)");
  $st->bind_param("ss", $email, $hash);
  $st->execute();
  respond(200, ["success" => true]);
} catch (mysqli_sql_exception $e) {
  if ($e->getCode() == 1062)
    respond(409, ["error" => "Email exists"]);
  respond(500, ["error" => "Server error"]);
}
