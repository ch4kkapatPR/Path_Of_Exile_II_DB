<?php
include '../db.php';

$sql = "SELECT 
            c.CharacterID,
            c.Name AS CharacterName,
            i.ItemID,
            i.ItemName,
            i.Rarity,
            ci.Quantity
        FROM `CharacterItem` ci
        JOIN `Character` c ON ci.CharacterID = c.CharacterID
        JOIN `Item` i ON ci.ItemID = i.ItemID";

$result = $conn->query($sql);

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

header('Content-Type: application/json');
echo json_encode($data);
$conn->close();
?>
