<?php

require_once "database.php";

$method = $_SERVER['REQUEST_METHOD'];

if($method == 'POST')
{
    $data = json_decode(file_get_contents("php://input"), true);

    $stmt = $pdo->prepare(
        "INSERT INTO aircraft
        (model,capacity,airline_id)
        VALUES (?,?,?)"
    );

    $stmt->execute([
        $data['model'],
        $data['capacity'],
        $data['airline_id']
    ]);

    echo json_encode([
        "message" => "Aircraft Added Successfully"
    ]);

    exit;
}

$stmt = $pdo->query(
    "SELECT * FROM aircraft"
);

echo json_encode(
    $stmt->fetchAll(PDO::FETCH_ASSOC)
);