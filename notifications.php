<?php
session_start();
include '../db/config.php';
include '../includes/session_check.php';

$user_id = $_SESSION['user_id'];
$user_role = $_SESSION['role'];

// Fetch notifications relevant to the logged-in user.
// Example notification system: Order status changes, new chat messages, job updates.

if ($user_role === 'Farmer') {
    // Farmer notifications: New orders and job applications
    $sql_orders = "SELECT id, customer_id, order_date, status FROM orders WHERE farmer_id = ? ORDER BY order_date DESC LIMIT 10";
    $stmt_orders = $conn->prepare($sql_orders);
    $stmt_orders->bind_param("i", $user_id);
    $stmt_orders->execute();
    $orders_result = $stmt_orders->get_result();

    $stmt_orders->close();

    include '../includes/header.php';
    echo "<h2>Notifications for Farmer</h2>";
    echo "<h3>Recent Orders</h3>";

    if ($orders_result->num_rows > 0) {
        echo "<ul>";
        while ($order = $orders_result->fetch_assoc()) {
            echo "<li>Order #" . $order['id'] . ", Customer: " . htmlspecialchars($order['customer_id']) . ", Status: " . htmlspecialchars($order['status']) . ", Date: " . $order['order_date'] . "</li>";
        }
        echo "</ul>";
    } else {
        echo "<p>No recent orders.</p>";
    }
    
} elseif ($user_role === 'Customer') {
    // Customer notifications: Order status updates
    $sql_orders = "SELECT id, farmer_id, order_date, status FROM orders WHERE customer_id = ? ORDER BY order_date DESC LIMIT 10";
    $stmt_orders = $conn->prepare($sql_orders);
    $stmt_orders->bind_param("i", $user_id);
    $stmt_orders->execute();
    $orders_result = $stmt_orders->get_result();

    $stmt_orders->close();

    include '../includes/header.php';
    echo "<h2>Notifications for Customer</h2>";
    echo "<h3>Recent Orders Status</h3>";

    if ($orders_result->num_rows > 0) {
        echo "<ul>";
        while ($order = $orders_result->fetch_assoc()) {
            echo "<li>Order #" . $order['id'] . ", Farmer: " . htmlspecialchars($order['farmer_id']) . ", Status: " . htmlspecialchars($order['status']) . ", Date: " . $order['order_date'] . "</li>";
        }
        echo "</ul>";
    } else {
        echo "<p>No recent notifications.</p>";
    }
    
} elseif ($user_role === 'Labour') {
    // Labour notifications: New job postings, application statuses
    $sql_jobs = "SELECT lj.id, lj.title, lj.created_at FROM labour_jobs lj ORDER BY lj.created_at DESC LIMIT 10";
    $result_jobs = $conn->query($sql_jobs);

    include '../includes/header.php';
    echo "<h2>Notifications for Labour</h2>";
    echo "<h3>Recent Job Postings</h3>";

    if ($result_jobs->num_rows > 0) {
        echo "<ul>";
        while ($job = $result_jobs->fetch_assoc()) {
            echo "<li>Job: " . htmlspecialchars($job['title']) . ", Posted on: " . $job['created_at'] . "</li>";
        }
        echo "</ul>";
    } else {
        echo "<p>No recent job postings.</p>";
    }
    
} else {
    echo "No notifications available.";
    exit();
}

include '../includes/footer.php';
?>
