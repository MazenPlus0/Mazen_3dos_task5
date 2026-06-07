<?php

require_once "database.php";

$method = $_SERVER['REQUEST_METHOD'];

try {

    if($method == 'POST')
    {
        $data = json_decode(file_get_contents("php://input"), true);

        $pdo->beginTransaction();

        $stmt = $pdo->prepare(
            "INSERT INTO financial_transactions
            (transaction_type,amount,description,transaction_date,airline_id)
            VALUES (?,?,?,?,?)"
        );

        $stmt->execute([
            $data['transaction_type'],
            $data['amount'],
            $data['description'],
            $data['transaction_date'],
            $data['airline_id']
        ]);

        if($data['transaction_type'] == 'sell')
        {
            $stmt = $pdo->prepare(
                "UPDATE airlines
                 SET current_balance = current_balance + ?
                 WHERE airline_id = ?"
            );

            $stmt->execute([
                $data['amount'],
                $data['airline_id']
            ]);
        }
        else
        {
            $stmt = $pdo->prepare(
                "UPDATE airlines
                 SET current_balance = current_balance - ?
                 WHERE airline_id = ?"
            );

            $stmt->execute([
                $data['amount'],
                $data['airline_id']
            ]);
        }

        $pdo->commit();

        echo json_encode([
            "message" => "Transaction Added Successfully"
        ]);

        exit;
    }

    if(isset($_GET['summary']))
    {
        $stmt = $pdo->query(
            "SELECT
                transaction_type,
                COUNT(*) as total_transactions,
                SUM(amount) as total_amount
             FROM financial_transactions
             GROUP BY transaction_type"
        );

        echo json_encode(
            $stmt->fetchAll(PDO::FETCH_ASSOC)
        );

        exit;
    }

    $stmt = $pdo->query(
        "SELECT * FROM financial_transactions"
    );

    echo json_encode(
        $stmt->fetchAll(PDO::FETCH_ASSOC)
    );

}
catch(Exception $e)
{
    if($pdo->inTransaction())
    {
        $pdo->rollBack();
    }

    http_response_code(500);

    echo json_encode([
        "error" => $e->getMessage()
    ]);
}