<?php

require_once "database.php";

$method = $_SERVER['REQUEST_METHOD'];

if($method == 'POST')
{
    $data = json_decode(file_get_contents("php://input"), true);

    $stmt = $pdo->prepare(
        "INSERT INTO aircraft_routes
        (aircraft_id,route_id,departure_datetime,arrival_datetime,passengers_num,ticket_price)
        VALUES (?,?,?,?,?,?)"
    );

    $stmt->execute([
        $data['aircraft_id'],
        $data['route_id'],
        $data['departure_datetime'],
        $data['arrival_datetime'],
        $data['passengers_num'],
        $data['ticket_price']
    ]);

    echo json_encode([
        "message" => "Route Assigned Successfully"
    ]);

    exit;
}

$stmt = $pdo->query("SELECT * FROM aircraft_routes");

echo json_encode(
    $stmt->fetchAll(PDO::FETCH_ASSOC)
);