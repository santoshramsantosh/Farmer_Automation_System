<?php


$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = htmlspecialchars(trim($_POST['name']));
    $email = filter_var(trim($_POST['email']), FILTER_VALIDATE_EMAIL);
    $subject = htmlspecialchars(trim($_POST['subject']));
    $message_text = htmlspecialchars(trim($_POST['message']));

    if ($name && $email && $subject && $message_text) {
        $message = "Thank you, $name! Your message has been received.";
    } else {
        $message = "Please fill all fields correctly.";
    }
}
?>

<!-- ✅ Navigation Bar Added -->
<nav>
    <a href="index.php">Home</a>
    <a href="about.php">About</a>
    <a href="contact.php">Contact</a>
    <?php if (isset($_SESSION['user_id'])): ?>
        <a href="../auth/logout.php">Logout</a>
    <?php else: ?>
        <a href="auth/login.php">Login</a>
        <a href="auth/register.php">Register</a>
    <?php endif; ?>
</nav>


<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: #f4f7f6;
        margin: 0;
        padding: 0;
        color: #333;
    }
    /* 🌿 Navigation Header */
        nav {
            background: #2e7d32;
            padding: 15px;
            text-align: center;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin: 0 18px;
            font-size: 18px;
            transition: 0.3s;
            font-weight: 600;
        }

        nav a:hover {
            color: #c8ffc8;
            text-decoration: underline;
        }


    h2 {
        text-align: center;
        color: #2e7d32;
        margin-top: 40px;
        font-size: 28px;
        letter-spacing: 1px;
    }

    .contact-container {
        max-width: 600px;
        background: #fff;
        margin: 40px auto;
        padding: 30px 40px;
        border-radius: 15px;
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
    }

    .contact-container label {
        display: block;
        font-weight: 600;
        margin-bottom: 6px;
        color: #2e7d32;
    }

    .contact-container input[type="text"],
    .contact-container input[type="email"],
    .contact-container textarea {
        width: 100%;
        padding: 12px;
        border: 2px solid #c8e6c9;
        border-radius: 10px;
        font-size: 15px;
        margin-bottom: 20px;
        transition: 0.3s;
        outline: none;
    }

    .contact-container input:focus,
    .contact-container textarea:focus {
        border-color: #4CAF50;
        box-shadow: 0 0 6px rgba(76, 175, 80, 0.3);
    }

    .contact-container input[type="submit"] {
        background: #4CAF50;
        color: white;
        border: none;
        padding: 12px 18px;
        border-radius: 8px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
        width: 100%;
        transition: 0.3s;
    }

    .contact-container input[type="submit"]:hover {
        background: #388e3c;
        transform: translateY(-2px);
    }

    .message {
        text-align: center;
        font-size: 17px;
        font-weight: 600;
        color: #2e7d32;
        background: #e8f5e9;
        padding: 12px;
        border-radius: 10px;
        margin-bottom: 20px;
    }

    .error {
        background: #ffebee;
        color: #c62828;
    }
</style>

<h2>Contact Support</h2>

<div class="contact-container">
    <?php if ($message): ?>
        <p class="message <?php echo strpos($message, 'Please') !== false ? 'error' : ''; ?>">
            <?php echo $message; ?>
        </p>
    <?php endif; ?>

    <form method="POST" action="contact.php">
        <label for="name">Name:</label>
        <input type="text" name="name" id="name" placeholder="Enter your name" required>

        <label for="email">Email:</label>
        <input type="email" name="email" id="email" placeholder="Enter your email" required>

        <label for="subject">Subject:</label>
        <input type="text" name="subject" id="subject" placeholder="Enter subject" required>

        <label for="message">Message:</label>
        <textarea name="message" id="message" rows="5" placeholder="Write your message here..." required></textarea>

        <input type="submit" value="Send Message">
    </form>
</div>

<?php include 'includes/footer.php'; ?>
