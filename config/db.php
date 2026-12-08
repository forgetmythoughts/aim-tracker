<?php

// 1. Variáveis com os dados da ligação
//    (host, nome da base de dados, utilizador, password)
$host = 'localhost';
$dbname = 'aim_tracker';
$username = 'root';
$password = '';

// 2. Montar o DSN numa variável $dsn
$dsn = "mysql:host=$host;dbname=$dbname;charset=utf8mb4";

// 3. Criar a ligação: guardar um novo objeto PDO na variável $pdo
//    (com o DSN, o utilizador, a password e as opções)
try {
    $pdo = new PDO($dsn, $username, $password);
    // Definir o modo de erro do PDO para exceção
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    // Em caso de erro, mostrar a mensagem de erro
    die("Erro na ligação à base de dados: " . $e->getMessage());
}