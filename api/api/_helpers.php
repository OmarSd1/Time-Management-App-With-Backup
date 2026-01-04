<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Accept");
header("Content-Type: application/json; charset=utf-8");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
  http_response_code(204);
  exit;
}

function respond($code, $data) {
  http_response_code($code);
  echo json_encode($data, JSON_UNESCAPED_UNICODE);
  exit;
}

function require_post() {
  if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    respond(405, ["error" => "POST only"]);
  }
}

function read_json() {
  $raw = file_get_contents("php://input");
  if (!$raw) respond(400, ["error" => "Empty body"]);
  $data = json_decode($raw, true);
  if (!is_array($data)) respond(400, ["error" => "Invalid JSON"]);
  return $data;
}
