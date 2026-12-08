<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <title>Registar score – Aim Tracker</title>
</head>
<body>
    <h1>Registar score</h1>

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