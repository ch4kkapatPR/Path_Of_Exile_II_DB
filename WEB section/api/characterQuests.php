<?php
include '../db.php';

$sql = "SELECT 
            c.CharacterID,
            c.Name AS CharacterName,
            q.QuestID,
            q.QuestName,
            cq.Status,
            cq.CompletionDate
        FROM `CharacterQuest` cq
        JOIN `Character` c ON cq.CharacterID = c.CharacterID
        JOIN `Quest` q ON cq.QuestID = q.QuestID";

$result = $conn->query($sql);

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

header('Content-Type: application/json');
echo json_encode($data);
$conn->close();
?>
