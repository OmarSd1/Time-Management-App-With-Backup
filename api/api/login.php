<?php
require "_helpers.php";
require "config.php";

require_post();
$d = read_json();

$email = strtolower(trim($d["email"] ?? ""));
$pass  = $d["password"] ?? "";

$st = $conn->prepare("SELECT id, password_hash FROM users WHERE email=? LIMIT 1");
$st->bind_param("s", $email);
$st->execute();
$r = $st->get_result();

if ($r->num_rows === 0) respond(401, ["error" => "Invalid credentials"]);

$row = $r->fetch_assoc();
if (!password_verify($pass, $row["password_hash"]))
  respond(401, ["error" => "Invalid credentials"]);

respond(200, [
  "success" => true,
  "user_id" => (int)$row["id"]
]);
