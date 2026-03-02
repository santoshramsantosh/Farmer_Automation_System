<?php
session_start();
include '../db/config.php';
include '../includes/session_check.php';

// Ensure user is logged in
if (!isset($_SESSION['user_id'], $_SESSION['role'])) {
    header("Location: ../auth/login.php");
    exit();
}
$user_id = $_SESSION['user_id'];
$user_role = $_SESSION['role'];

// Get chat partner info from GET parameters
if (!isset($_GET['partner_id'], $_GET['partner_role'])) {
    echo "No chat partner specified.";
    exit();
}
$partner_id = intval($_GET['partner_id']);
$partner_role = $_GET['partner_role'];

$valid_roles = ['Farmer', 'Labour', 'Customer'];
if (!in_array($partner_role, $valid_roles)) {
    echo "Invalid chat partner role.";
    exit();
}

// Handle sending a message
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['message'])) {
    $message = trim($_POST['message']);
    if ($message !== '') {
        $stmt = $conn->prepare("INSERT INTO chat_messages 
                (sender_id, sender_role, receiver_id, receiver_role, message, sent_at)
                VALUES (?, ?, ?, ?, ?, NOW())");
        $stmt->bind_param("issss", $user_id, $user_role, $partner_id, $partner_role, $message);
        $stmt->execute();
        $stmt->close();
        // Redirect to avoid form resubmission
        header("Location: messages.php?partner_id=$partner_id&partner_role=$partner_role");
        exit();
    }
}

// Fetch chat history between these users
$sql = "SELECT sender_id, sender_role, message, sent_at
        FROM chat_messages
        WHERE (sender_id = ? AND receiver_id = ? AND sender_role = ? AND receiver_role = ?)
           OR (sender_id = ? AND receiver_id = ? AND sender_role = ? AND receiver_role = ?)
        ORDER BY sent_at ASC";
$stmt = $conn->prepare($sql);
$stmt->bind_param("iissiiss",
    $user_id, $partner_id, $user_role, $partner_role,
    $partner_id, $user_id, $partner_role, $user_role
);
$stmt->execute();
$result = $stmt->get_result();

include '../includes/header.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Chat with <?php echo htmlspecialchars($partner_role . ' #' . $partner_id); ?></title>
    <style>
        .chat-container {
            border: 1px solid #ccc; padding: 10px; max-width: 700px;
            height: 320px; overflow-y: scroll; background: #f9f9f9;
            margin: 30px auto 0 auto; border-radius: 14px;
        }
        .msg-row {
            margin-bottom: 12px;
            padding: 5px 12px;
        }
        .msg-right {
            text-align: right;
            background: #e0ffe4;
            border-radius: 9px 0 9px 9px;
        }
        .msg-left {
            text-align: left;
            background: #eee;
            border-radius: 0 9px 9px 9px;
        }
        .msg-role {
            font-weight: bold;
            color: #219150;
        }
        .msg-date {
            color: #888; font-size: 13px;
        }
        .send-form-container {
            max-width: 700px; margin: 20px auto 0 auto;
        }
        textarea {
            width: 100%; border-radius: 8px; border: 1px solid #ccc; padding: 8px; font-size: 15px;
        }
        input[type="submit"] {
            background: #27ae60; color: #fff; font-size: 16px; border: none; padding: 9px 30px;
            border-radius: 10px; font-weight: bold; margin-top: 6px; cursor: pointer;
        }
        input[type="submit"]:hover { background: #219150;}
    </style>
</head>
<body>

<h2 style="text-align:center; margin-top:20px;">Chat with <?php echo htmlspecialchars($partner_role . ' #' . $partner_id); ?></h2>

<div class="chat-container">
    <?php while ($row = $result->fetch_assoc()): ?>
        <div class="msg-row <?php echo ($row['sender_id'] == $user_id) ? 'msg-right' : 'msg-left'; ?>">
            <span class="msg-role"><?= htmlspecialchars($row['sender_role']); ?>:</span>
            <?= nl2br(htmlspecialchars($row['message'])); ?>
            <br>
            <span class="msg-date"><?= $row['sent_at']; ?></span>
        </div>
    <?php endwhile; ?>
</div>

<div class="send-form-container">
<form method="POST" action="messages.php?partner_id=<?php echo $partner_id; ?>&partner_role=<?php echo htmlspecialchars($partner_role); ?>">
    <textarea name="message" rows="3" required placeholder="Type your message..."></textarea><br>
    <input type="submit" value="Send Message">
</form>
</div>

</body>
</html>

<?php
$stmt->close();
include '../includes/footer.php';
?>
