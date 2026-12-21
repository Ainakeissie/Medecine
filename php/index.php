<?php
header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Pragma: no-cache");
header("Expires: 0");

$url = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

$url = urldecode($url);

if (preg_match('#^/patient/\[?([0-9]+)\]?$#', $url, $matches)) {

    $idPatient = $matches[1];

    require_once 'fiche.php';

} else {

    echo "Page introuvable";

}

?>