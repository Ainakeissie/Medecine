<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche patient</title>
</head>

<body>
    <h1>Fiche du patient</h1>

    <?php
    $api = "http://localhost:8080/medecine/api/patient/fiche?id=" . $idPatient;

    $response = @file_get_contents($api);

    if ($response === false) {
        echo "<p>Impossible de contacter l'API Java.</p>";
    } else {
        $data = json_decode($response, true);

        if (is_array($data)) {
            echo "<p>Code QR : <br>";

            echo "<img src='http://172.20.10.5/cdn/patient/%5B" .
                $idPatient .
                "%5D/qrcode/%5B" .
                $idPatient .
                "%5D-qrcode.png' width='200' height='200' />";

            echo "</p>";
            echo "<p>Nom : " . htmlspecialchars($data['nom'] ?? '') . "</p>";
            echo "<p>Prénom : " . htmlspecialchars($data['prenom'] ?? '') . "</p>";
            $dateNaissance = date(
                'd/m/Y',
                $data['dateNaissance'] / 1000
            );

            echo "<p>Date de naissance : " .
                htmlspecialchars($dateNaissance) .
                "</p>";
        } else {
            echo "<p>Erreur lors de la récupération des données du patient.</p>";
        }
    }
    ?>
</body>

</html>