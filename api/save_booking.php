<?php
header('Content-Type: application/json; charset=utf-8');

$raw = file_get_contents('php://input');
$data = json_decode($raw, true);
if (!$data) {
    echo json_encode(['success' => false, 'message' => 'Données JSON invalides']);
    exit;
}
 
$client = $data['client'] ?? null;
$reservation = $data['reservation'] ?? null;
if (!$client || !$reservation) {
    echo json_encode(['success' => false, 'message' => 'Données manquantes (client ou reservation)']);
    exit;
}

$dir = __DIR__ . '/../data';
if (!is_dir($dir)) mkdir($dir, 0777, true);
$file = $dir . '/bookings.json';
if (!file_exists($file)) file_put_contents($file, json_encode([]));

$bookings = json_decode(file_get_contents($file), true);
if (!is_array($bookings)) $bookings = [];

$id = uniqid('B');
$entry = ['id' => $id, 'client' => $client, 'reservation' => $reservation, 'created' => date('c')];
$bookings[] = $entry;

$written = file_put_contents($file, json_encode($bookings, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE), LOCK_EX);
if ($written === false) {
    echo json_encode(['success' => false, 'message' => 'Impossible d\'écrire le fichier de réservation']);
    exit;
}

echo json_encode(['success' => true, 'id' => $id]);
