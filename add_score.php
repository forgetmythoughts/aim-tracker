<?php
    require_once __DIR__ . '/config/db.php';
    $errors = [];

    if ($_SERVER['REQUEST_METHOD'] === 'POST') 
    {
        $date = $_POST['session_date'];
        $scenario_id = $_POST['scenario_id'];
        $score = $_POST['score'];
        $accuracy = $_POST['accuracy'];

        var_dump($date, $scenario_id, $score, $accuracy);
        if($scenario_id < 1 || $scenario_id > 3) {
            $errors[] = "Cenário inválido.";
        }
        $d = DateTime::createFromFormat('Y-m-d', $date);

        if (!$d || $d->format('Y-m-d') != $date) {
            $errors[] = "Data inválida.";
        }
        if (!is_numeric($score) || $score < 0) {
            $errors[] = 'O score tem de ser um número positivo.';
        }
        if ($accuracy !== '') {
            if (!is_numeric($accuracy) || $accuracy < 0 || $accuracy > 100) {
                $errors[] = 'A accuracy tem de ser um número entre 0 e 100.';
            }
        }
        
    }

?>
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Registar score – Aim Tracker</title>
</head>
<body>
    <h1>Registar score</h1>
        <?php foreach ($errors as $error): ?>
            <p style="color: red;"><?= $error ?></p>
        <?php endforeach; ?>
    <form method="post">
        <p>
            <!-- 1. Data (input do tipo date, name="session_date") -->
            <label for="session_date">Data:</label>
            <input type="date" id="session_date" name="session_date" required>
        </p>
            
        <p>
            <!-- 2. Cenário (select com name="scenario_id" e 2 ou 3 options à mão) -->
            <label for="scenario_id">Cenário:</label>
            <select id="scenario_id" name="scenario_id" required>
                <option value="">Selecione um cenário</option>
                <option value="1">Cenário 1</option>
                <option value="2">Cenário 2</option>
                <option value="3">Cenário 3</option>
            </select>
        </p>
        <p>
            <!-- 3. Score (input do tipo number, name="score", aceita decimais) -->
            <label for="score">Score:</label>
            <input type="number" id="score" name="score" step="0.01" min="0" required>
        </p>
        <p>
            <!-- 4. Accuracy (input do tipo number, name="accuracy", entre 0 e 100) -->
            <label for="accuracy">Accuracy:</label>
            <input type="number" id="accuracy" name="accuracy" step="0.01" min="0" max="100">
        </p>
            <!-- 5. Botão para enviar -->
        <p>
            <button type="submit">Registar Score</button>
        </p>
    </form>
</body>
</html>