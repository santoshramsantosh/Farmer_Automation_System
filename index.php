<?php  ?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Farmer Automation System</title>
    <style>
        /* Reset basic styles for common elements */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Body styling with background image and font */
        body {
            font-family: Arial, sans-serif;
            background-image: url('19img.jpg'); /* Update the path if needed */
            background-size: cover;
            background-position: center;
            height: 100vh;
            color: #fff;
        }

        /* Navbar style with fixed position and transparent background */
        .navbar {
            width: 100%;
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
            position: fixed;
            top: 0;
            left: 0;
            background: transparent;
            z-index: 999;
        }

        /* Logo styling with circular image */
        .logo img {
            width: 60px;
            height: 60px;
            border-radius: 50%;
        }

        /* Menu list styling with flex layout */
        .menu ul {
            list-style: none;
            display: flex;
            gap: 40px;
        }

        /* Links styling with hover effects */
        .menu ul li a {
            text-decoration: none;
            color: cyan;
            font-size: 24px;
            font-weight: bold;
            padding: 10px 20px;
            border: 2px solid pink;
            border-radius: 30px;
            transition: background 0.3s, color 0.3s;
        }

        .menu ul li a:hover {
            background: rgba(255, 192, 203, 0.4);
            color: black;
        }

        /* Content styling with spacing below navbar */
        .content {
            margin-top: 100px; /* To avoid overlapping with navbar */
            padding: 20px;
            text-align: center;
            font-size: 40px;
        }

        /* Style for login/register buttons */
        .auth-links {
            margin-top: 40px;
        }

        .auth-links .btn {
            display: inline-block;
            margin: 0 10px;
            padding: 10px 25px;
            font-size: 20px;
            color: white;
            background-color: #007bff;
            border-radius: 10px;
            text-decoration: none;
            transition: background-color 0.3s;
        }

        .auth-links .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="navbar">
    <div class="logo">
        <img src="21img.jpg" alt="Logo">
    </div>
    
</div>

<div class="content">
    <h1>Welcome to Farmer Automation System</h1>
    <p>Your one-stop platform for managing farming activities including seed sales, fertilizer supply, labour jobs, and customer orders.</p>

    <div class="auth-links">
        <a href="auth/login.php" class="btn">Login</a>
        <a href="auth/register.php" class="btn">Register</a>
    </div>
</div>

</body>
</html>

<?php  ?>
