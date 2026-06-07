<?php

require_once "database.php";

$method = $_SERVER['REQUEST_METHOD'];

if($method == 'POST')
{
    $data = json_decode(file_get_contents("php://input"), true);

    $stmt = $pdo->prepare(
        "INSERT INTO employees
        (e_name,birth_date,gender,position,airline_id)
        VALUES (?,?,?,?,?)"
    );

    $stmt->execute([
        $data['e_name'],
        $data['birth_date'],
        $data['gender'],
        $data['position'],
        $data['airline_id']
    ]);

    echo json_encode([
        "message" => "Employee Added Successfully"
    ]);

    exit;
}

if(isset($_GET['name']))
{
    $stmt = $pdo->prepare(
        "SELECT * FROM employees
         WHERE e_name LIKE ?"
    );

    $stmt->execute([
        "%" . $_GET['name'] . "%"
    ]);

    echo json_encode(
        $stmt->fetchAll(PDO::FETCH_ASSOC)
    );

    exit;
}