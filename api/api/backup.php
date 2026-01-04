<?php
require "_helpers.php";
require "config.php";

require_post();
$d = read_json();

$user_id = (int)($d["user_id"] ?? 0);
$backup  = $d["backup_data"] ?? null;

if ($user_id <= 0 || $backup === null)
  respond(400, ["error" => "Invalid data"]);

$st = $conn->prepare("SELECT id FROM users WHERE id=? LIMIT 1");
$st->bind_param("i", $user_id);
$st->execute();
if ($st->get_result()->num_rows === 0)
  respond(404, ["error" => "User not found"]);

$payload = is_string($backup)
  ? $backup
  : json_encode($backup, JSON_UNESCAPED_UNICODE);

$st2 = $conn->prepare("INSERT INTO backups (user_id, backup_data) VALUES (?,?)");
$st2->bind_param("is", $user_id, $payload);
$st2->execute();

respond(200, [
  "success" => true,
  "backup_id" => (int)$conn->insert_id
]);
