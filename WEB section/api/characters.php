<?php
include '../db.php';

$sql = "SELECT 
            c.CharacterID,
            c.Name AS CharacterName,
            c.Level,
            c.Exp,
            p.Username AS PlayerName,
            cl.ClassName,
            l.LeagueName
        FROM `character` c
        JOIN `player` p ON c.PlayerID = p.PlayerID
        JOIN `class` cl ON c.ClassID = cl.ClassID
        JOIN `league` l ON c.LeagueID = l.LeagueID";

$result = $conn->query($sql);

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

header('Content-Type: application/json');
echo json_encode($data);
$conn->close();
?>
