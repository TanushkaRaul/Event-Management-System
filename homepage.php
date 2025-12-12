<?php

include 'header.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $company = $_POST['company'];
    $email = $_POST['email'];
    $password = $_POST['password'];
    $phone = $_POST['phone'];

    // Save to file (for testing only)
    $file = fopen("submissions.txt", "a");
    fwrite($file, "$company, $email, $password, $phone\n");
    fclose($file);

    $confirmation = "🎉 Thank you for signing up, $company! We're excited to work with you 🚀";
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Raul Event Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #f8f9fa, #eef1f6);
            color: #333;
        }

        .main-container {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            padding: 60px 10%;
            background: linear-gradient(135deg, #2ea299, #c7e76f, #00dbde);
            background-size: 400% 400%;
            animation: bgShift 10s ease infinite;
        }

        @keyframes bgShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .content {
            flex: 1;
            min-width: 320px;
            max-width: 550px;
            color: #fff;
            animation: fadeInLeft 1.2s ease-in-out;
        }

        @keyframes fadeInLeft {
            from { transform: translateX(-50px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        .content h4 {
            font-weight: 500;
            font-size: 16px;
            margin-bottom: 10px;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: #ffeb3b;
        }

        .content h1 {
            font-size: 46px;
            font-weight: 700;
            margin-bottom: 20px;
            line-height: 1.3;
            text-shadow: 0 0 8px rgba(0,0,0,0.3);
        }

        .content p {
            font-size: 16px;
            line-height: 1.7;
            margin-bottom: 15px;
        }

        .content ul {
            list-style-type: disc;
            margin-left: 20px;
            margin-bottom: 20px;
        }

        .confirmation {
            margin-top: 20px;
            background: linear-gradient(90deg, #00e676, #66ffa6);
            padding: 14px;
            border-radius: 10px;
            font-weight: bold;
            color: #222;
            box-shadow: 0 0 12px rgba(0,0,0,0.3);
            animation: pulse 1.5s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); box-shadow: 0 0 12px rgba(0,230,118,0.7); }
            50% { transform: scale(1.03); box-shadow: 0 0 20px rgba(0,230,118,1); }
            100% { transform: scale(1); box-shadow: 0 0 12px rgba(0,230,118,0.7); }
        }

        .image-section {
            flex: 1;
            min-width: 300px;
            text-align: center;
            animation: fadeInRight 1.2s ease-in-out;
        }

        @keyframes fadeInRight {
            from { transform: translateX(50px); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        .image-section img {
            max-width: 100%;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.4);
            transition: 0.4s;
        }

        .image-section img:hover {
            transform: scale(1.05);
            box-shadow: 0 12px 25px rgba(0,0,0,0.6);
        }

        @media (max-width: 768px) {
            .main-container {
                flex-direction: column;
                padding: 40px 5%;
                text-align: center;
            }
            .content h1 {
                font-size: 34px;
            }
        }
    </style>
</head>
<body>
    <main class="main-container">
        <div class="content">
            <h4>ALL-IN-ONE EVENT MANAGEMENT SOFTWARE</h4>
            <h1>Built for the events<br>of today—and tomorrow</h1>
            <p>Everything you need to craft impactful event experiences all while staying technologically relevant, now and always.</p>
            
            <p><strong>Why choose Raul Events?</strong></p>
            <ul>
                <li>Customizable event planning tools</li>
                <li>Real-time guest tracking & analytics</li>
                <li>On-site coordination support</li>
                <li>Budget and vendor management</li>
            </ul>

            <p>Trusted by top corporates, startups, and wedding planners across India, our platform ensures your event goes smoothly from start to finish.</p>

            <?php if (!empty($confirmation)): ?>
                <p class="confirmation"><?php echo $confirmation; ?></p>
            <?php endif; ?>
        </div>

        <div class="image-section">
            <img src="image/e1.jpg" alt="Event Image" height="500">
        </div>
    </main>
   <?php include 'footer.php'; ?>
</body>
</html>
