<?php
// api.php - Version finale optimisée
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

// 1. CONFIGURATION DB & API
$host = "localhost";
$db_name = "sfeir_quest";
$username = "root"; 
$password = "";     
$gemini_key = "AIzaSyChnM6K6dhN_uBTNw_EuSOVwJcSZiJhWV4"; 

// 2. Récupération des données
$input = json_decode(file_get_contents("php://input"), true);
if (!$input) {
    echo json_encode(["success"=>false, "error"=>"Pas de données reçues"]);
    exit;
}

$user = htmlspecialchars($input['username']);
$mission = htmlspecialchars($input['mission']);
$details = htmlspecialchars($input['details']);
$currentYear = date("Y");

// 3. Validation serveur
if(empty($user) || empty($mission) || empty($details)) {
    echo json_encode(["success"=>false, "error"=>"Tous les champs sont requis"]);
    exit;
}
if($mission === "don" && (!is_numeric($details) || $details <= 0)) {
    echo json_encode(["success"=>false, "error"=>"Montant invalide pour le don"]);
    exit;
}

// 4. Préparation du prompt IA
$projectName = "NeoSynth AI";
$promptText = "Agis comme Axolotl, assistant Cyberpunk. L'utilisateur $user a choisi la mission '$mission' en $currentYear. Génère un message bref et immersif, positif et motivant, mentionnant le projet techno futuriste '$projectName'. Style : gamer, futuriste, immersif, quelques emojis.";

// 5. Appel API Gemini
$api_url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=" . $gemini_key;
$data = [
    "contents"=>[["role"=>"user","parts"=>[["text"=>$promptText]]]],
    "generationConfig"=>["temperature"=>0.7,"maxOutputTokens"=>1024]
];

$ch = curl_init($api_url);
curl_setopt($ch, CURLOPT_HTTPHEADER, ["Content-Type: application/json"]);
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

$response = curl_exec($ch);
$http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

$ai_message = $response && $http_code === 200 ? json_decode($response,true)['candidates'][0]['content']['parts'][0]['text'] ?? "Merci $user !" : "Merci $user ! Ton action '$mission' a été reçue pour $projectName.";

// 6. Sauvegarde MySQL
try {
    $conn = new PDO("mysql:host=$host;dbname=$db_name", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $stmt = $conn->prepare("INSERT INTO transmissions (username, mission, details, ai_response) VALUES (:u, :m, :d, :a)");
    $stmt->execute([':u'=>$user,':m'=>$mission,':d'=>$details,':a'=>$ai_message]);
    $db_saved = true;
} catch(PDOException $e) {
    $db_saved = false;
    error_log("PDO Error: " . $e->getMessage());
}

// 7. Réponse JSON complète
echo json_encode([
    "success"=>true,
    "username"=>$user,
    "mission"=>$mission,
    "project"=>$projectName,
    "year"=>$currentYear,
    "ai_message"=>$ai_message,
    "db_saved"=>$db_saved
]);
?>
