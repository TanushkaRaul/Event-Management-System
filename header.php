<?php
session_start();
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Navbar</title>
    <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
        }

        /* Navbar container */
        .navbar {
            background: linear-gradient(135deg, #021426ff, #021426ff);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 25px;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 3px 6px rgba(55, 2, 67, 0.2);
        }

        /* Logo */
        /* Logo container */
.logo {
    font-size: 1.5rem;
    font-weight: bold;
    color: #7dd1e8ff;
    display: flex;
    align-items: center;
    gap: 10px;  /* text आणि logo मध्ये space */
}

/* Logo image */
.logo img {
    height: 40px;   /* logo size control कर */
    width: auto;
}


        /* Nav links */
        .nav-links {
            list-style: none;
            display: flex;
            align-items: center;
            transition: all 0.3s ease-in-out;
        }

        .nav-links li {
            margin: 0 15px;
        }

        .nav-links a {
            text-decoration: none;
            color: white;
            font-size: 1rem;
            font-weight: 500;
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #9efac7ff;
            border-bottom: 2px solid #9efac7ff;
            padding-bottom: 3px;
        }

        /* User text */
        .user {
            color: #9efac7ff;
            font-weight: bold;
        }

        /* Mobile toggle button */
        .menu-toggle {
            display: none;
            font-size: 1.8rem;
            cursor: pointer;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-links {
                position: absolute;
                top: 60px;
                right: 0;
                background: #2c3e50;
                flex-direction: column;
                width: 200px;
                text-align: right;
                display: none;
            }

            .nav-links.active {
                display: flex;
            }

            .nav-links li {
                margin: 15px 20px;
            }

            .menu-toggle {
                display: block;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="logo">
         <img src="image/tr.png" alt="Raul Events Logo">
              Raul Events
        </div>
        <ul class="nav-links">
            <li><a href="homepage.php">Home</a></li>
            <li><a href="about.php">About</a></li>
            <li><a href="services.php">Services</a></li>
            <li><a href="admin/login.php">Admin</a></li>
            <?php if (isset($_SESSION['username'])): ?>
                <li class="user">Welcome, <?php echo htmlspecialchars($_SESSION['username']); ?></li>
                <li><a href="logout.php">Logout</a></li>
            <?php else: ?>
                <li><a href="login.php">Login</a></li>
            <?php endif; ?>
        </ul>
        <!-- Mobile Menu Toggle -->
        <div class="menu-toggle">&#9776;</div>
    </nav>

    <script>
        // Mobile toggle
        const toggle = document.querySelector(".menu-toggle");
        const navLinks = document.querySelector(".nav-links");

        toggle.addEventListener("click", () => {
            navLinks.classList.toggle("active");
        });
    </script>
</body>
</html>
