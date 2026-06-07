<?php

require_once "database.php";

$method = $_SERVER['REQUEST_METHOD'];

if($method == 'POST')
{
    $data = json_decode(file_get_contents("php://input"), true);

    $stmt = $pdo->prepare(
        "INSERT INTO routes
        (origin,destination,distance,classification)
        VALUES (?,?,?,?)"
    );

    $stmt->execute([
        $data['origin'],
        $data['destination'],
        $data['distance'],
        $data['classification']
    ]);

    echo json_encode([
        "message" => "Route Added Successfully"
    ]);

    exit;
}

$stmt = $pdo->query("SELECT * FROM routes");

echo json_encode(
    $stmt->fetchAll(PDO::FETCH_ASSOC)
);