<?php
$host = 'localhost';
$db   = 'pokedex_lista'; 
$user = 'root'; 
$pass = '';     

try {
    $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die("<h1>Error:</h1> No se encuentra la base de datos 'pokedex_lista'. <br> Ejecuta el código SQL en phpMyAdmin primero.");
}

$stmt = $pdo->query("SELECT COUNT(*) FROM registros");
$cantidad = $stmt->fetchColumn();

if ($cantidad == 0) {
    // Si está vacía, pedimos los datos a la API
    $api_url = "https://pokeapi.co/api/v2/pokemon?limit=150";
    $json_data = file_get_contents($api_url);
    $data = json_decode($json_data, true);

    if (isset($data['results'])) {
        $insertStmt = $pdo->prepare("INSERT INTO registros (numero, nombre) VALUES (:num, :nom)");
        
        foreach ($data['results'] as $index => $pokemon) {
            $numero = $index + 1;
            $nombre = ucfirst($pokemon['name']);

            $insertStmt->execute([
                ':num' => $numero,
                ':nom' => $nombre
            ]);
        }
        // Recargamos para ver los datos
        header("Refresh:0"); 
        exit;
    }
}
$consulta = $pdo->query("SELECT * FROM registros");
$lista_pokemones = $consulta->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Proyecto Independiente - Lista</title>
    <style>
        /* Diseño Diferente: Estilo Reporte Ejecutivo */
        body { font-family: 'Courier New', Courier, monospace; background: #333; color: #eee; padding: 30px; }
        .hoja {
            background: #fff;
            color: #333;
            max-width: 700px;
            margin: 0 auto;
            padding: 40px;
            box-shadow: 0 0 15px #000;
        }
        h1 { text-align: center; border-bottom: 2px dashed #333; padding-bottom: 20px; }
        ul { list-style: none; padding: 0; }
        li {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            display: flex;
            justify-content: space-between;
        }
        li:hover { background-color: #f9f9f9; font-weight: bold;}
        .id-poke { color: #d35400; font-weight: bold; }
    </style>
</head>
<body>

    <div class="hoja">
        <h1>REPORTE DE BASE DE DATOS 2</h1>
        <p>Conectado a: <strong>pokedex_lista</strong></p>
        <p>Total registros: <?php echo count($lista_pokemones); ?></p>

        <ul>
            <?php foreach ($lista_pokemones as $item): ?>
                <li>
                    <span>
                        <span class="id-poke">[ID: <?php echo $item['numero']; ?>]</span> 
                        <?php echo $item['nombre']; ?>
                    </span>
                    <span>OK</span>
                </li>
            <?php endforeach; ?>
        </ul>
    </div>

</body>
</html>