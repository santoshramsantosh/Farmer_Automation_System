<?php
session_start();
include '../db/config.php';
include '../includes/session_check.php';

if (!isset($_SESSION['user_id'], $_SESSION['role'])) {
    header("Location: ../auth/login.php");
    exit();
}
$user_id = $_SESSION['user_id'];

// List all users except the current user
$stmt = $conn->prepare("SELECT id, username, role FROM users WHERE id != ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

include '../includes/header.php';
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"><title>Select Chat Partner</title>
</head>
<body>
<h2>Select Chat Partner</h2>
<table border="1" cellpadding="8">
    <thead>
        <tr><th>Username</th><th>Role</th><th>Action</th></tr>
    </thead>
    <tbody>
        <?php while ($row = $result->fetch_assoc()): ?>
        <tr>
            <td><?= htmlspecialchars($row['username']); ?></td>
            <td><?= htmlspecialchars($row['role']); ?></td>
            <td>
                <a href="messages.php?partner_id=<?= $row['id']; ?>&partner_role=<?= $row['role']; ?>">Chat</a>
            </td>
        </tr>
        <?php endwhile; ?>
    </tbody>
</table>
<?php
$stmt->close();
include '../includes/footer.php';
?>
</body>
</html>
