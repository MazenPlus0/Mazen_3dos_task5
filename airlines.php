<?php
require_once "database.php";
$method = $_SERVER['REQUEST_METHOD'];
if($method == 'POST'){
    $data = json_decode(file_get_contents("php://input"), true);
    $stmt = $pdo->prepare(
        "INSERT INTO airlines (airline_name,address,contact_person,phone_number,current_balance) VALUES (?,?,?,?,?)");
        $stmt->execute([
            $data['airline_name'],
            $data['address'],
            $data['contact_person'],
            $data['phone_number'],
            $data['current_balance']
        ]);
        echo json_encode(["message" => "Airline Added Successfully"]);
        exit;
}
if($method == 'PATCH'){
    $data = json_decode(file_get_contents("php://input"), true);
     $stmt = $pdo->prepare(
        "UPDATE airlines SET 
        airline_name=?,
        address=?,
        contact_person=?,
        phone_number=?,
        current_balance=?
        WHERE airline_id=?");
        $stmt->execute([
            $data['airline_name'],
            $data['address'],
            $data['contact_person'],
            $data['phone_number'],
            $data['current_balance'],
            $data['airline_id']
        ]);
        echo json_encode(["message" => "Airline Edited Successfully"]);
        exit;
}
if($method == 'DELETE'){
    $id = $_GET['id'];
    $stmt = $pdo->prepare("DELETE FROM airlines WHERE airline_id=?");
    $stmt->execute([$id]);
    echo json_encode(["message" => "Airline Deleted Successfully"]);
    exit;
}
if(isset($_GET['id'])){
    $id = $_GET['id'];
    $stmt = $pdo->prepare("SELECT * FROM airlines WHERE airline_id = ?");
    $stmt->execute([$id]);
    echo json_encode($stmt->fetch(PDO::FETCH_ASSOC));
}
elseif(isset($_GET['name'])){
    $name = $_GET['name'];
    $stmt = $pdo->prepare("SELECT * FROM airlines WHERE airline_name = ?");
    $stmt->execute([$name]);
    echo json_encode($stmt->fetch(PDO::FETCH_ASSOC));
}
else{
    $stmt = $pdo->query("SELECT * FROM airlines");
    echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
}
?>