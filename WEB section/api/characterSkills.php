<?php
include '../db.php';

$sql = "SELECT 
            c.CharacterID,
            c.Name AS CharacterName,
            s.SkillID,
            s.SkillName,
            s.Type,
            cs.Level AS SkillLevel,
            cs.SocketLink
        FROM `CharacterSkill` cs
        JOIN `Character` c ON cs.CharacterID = c.CharacterID
        JOIN `Skill` s ON cs.SkillID = s.SkillID";

$result = $conn->query($sql);

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

header('Content-Type: application/json');
echo json_encode($data);
$conn->close();
?>
