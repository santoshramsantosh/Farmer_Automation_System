<?php

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About | Farmer Automation System</title>
    <style>
        body {
            font-family: "Poppins", sans-serif;
            background: #f5fff5;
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

        footer {
            background: #2e7d32;
            color: white;
            text-align: center;
            padding: 12px;
            width: 100%;
            margin-top: 60px;
            font-size: 14px;
        }

        .about-wrapper {
            max-width: 1100px;
            margin: 80px auto;
            background: #fff;
            padding: 50px 60px;
            border-radius: 16px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.1);
        }
        .about-wrapper h2 {
            color: #2e7d32;
            font-size: 36px;
            text-align: center;
            margin-bottom: 20px;
            font-weight: 700;
        }
        .about-wrapper p {
            font-size: 18px;
            line-height: 1.8;
            text-align: justify;
            color: #444;
            margin-bottom: 20px;
        }
        .about-highlight {
            background: #ecf9ec;
            border-left: 5px solid #4caf50;
            padding: 20px 25px;
            border-radius: 10px;
            margin: 30px 0;
            color: #2e7d32;
            font-size: 17px;
        }
        .feature-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }
        .feature-card {
            background: #f9fff9;
            border: 1px solid #c8e6c9;
            border-radius: 14px;
            padding: 25px;
            text-align: center;
            transition: all 0.3s ease;
        }
        .feature-card:hover {
            background: #c8e6c9;
            transform: translateY(-5px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        }
        .feature-card span {
            font-size: 38px;
            display: block;
            margin-bottom: 10px;
            color: #388e3c;
        }
        .feature-card p {
            font-size: 16px;
            color: #2e7d32;
            margin: 0;
        }
        @media (max-width: 768px) {
            .about-wrapper {
                width: 90%;
                padding: 30px;
            }
            .about-wrapper h2 {
                font-size: 28px;
            }
            .about-wrapper p {
                font-size: 16px;
            }
        }
    </style>
</head>

<body>

<!-- ✅ Navigation Menu Added -->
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

<div class="about-wrapper">
    <h2>About Farmer Automation System</h2>

    <p>
        The <strong>Farmer Automation System</strong> enhances the agricultural ecosystem by connecting 
        farmers, customers, and labourers in a single, smart digital platform.
    </p>

    <div class="about-highlight">
        🌱 This system empowers farmers to sell products directly, hire labour easily, and manage agricultural resources efficiently.
    </div>

    <p>
        The platform supports product management, job applications, and seamless communication among all stakeholders.
        It provides a transparent and efficient ecosystem for agricultural business.
    </p>

    
</div>

<footer>
    &copy; <?php echo date("Y"); ?> Farmer Automation System | All Rights Reserved
</footer>

</body>
</html>
