<?php
require "_helpers.php";
require "config.php";

require_post();
$d = read_json();

$user_id = (int)($d["user_id"] ?? 0);
if ($user_id <= 0) respond(400, ["error" => "Invalid user"]);

$st = $conn->prepare("
  SELECT backup_data
  FROM backups
  WHERE user_id=?
  ORDER BY created_at DESC
  LIMIT 1
");
$st->bind_param("i", $user_id);
$st->execute();
$r = $st->get_result();

if ($r->num_rows === 0)
  respond(404, ["error" => "No backup"]);

$row = $r->fetch_assoc();
$data = json_decode($row["backup_data"], true);

respond(200, [
  "success" => true,
  "backup_data" => $data ?? $row["backup_data"]
]);
