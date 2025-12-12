<?php 
include 'header.php'; ?>
<html>
<head>
    <meta charset="UTF-8">
    <title>About Us - Eventastic</title>
    <link rel="stylesheet" href="about.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f2f2f2;
            margin: 0;
            padding: 0;
            color: #333;
        }

        .about-container {
            max-width: 1100px;
            margin: 30px auto;
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        h1, h2, h3 {
            color: #4b0082;
        }

        .tagline {
            font-size: 18px;
            margin-bottom: 30px;
            font-style: italic;
            color: #555;
        }

        .about-section {
            margin-bottom: 40px;
        }

        ul {
            padding-left: 20px;
        }

        .team-photos {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .team-member {
            flex: 1 1 200px;
            text-align: center;
        }

        .team-member img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .team-member p {
            margin-top: 10px;
            font-weight: 500;
        }
    </style>
</head>
<body>

<div class="about-container">
    <h1>About Us</h1>
    <p class="tagline">Creating Unforgettable Moments, One Event at a Time</p>

    <!-- Company Info -->
    <section class="about-section">
        <h2>About Eventastic</h2>
        <p><strong>Eventastic</strong> is a premier event management company founded with the mission to redefine the way events are organized and experienced. Established in 2020 by a group of passionate youth led by <strong>Tanushka Raul</strong>, the company started by managing college fests and quickly expanded into a full-scale event planning service.</p>

        <p>We specialize in curating personalized and impactful events that blend creativity, planning precision, and technical excellence. Whether it’s an educational seminar, a cultural night, a dream wedding, or a corporate conference — we ensure each event is unique and flawless.</p>

        <h3>Our Journey</h3>
        <p>What started as a 3-member student initiative has now grown into a full-fledged team of professionals. Over the last 4 years, we have organized 100+ events across Maharashtra, earning a reputation for timely delivery, budget-friendly solutions, and customer satisfaction.</p>

        <h3>Our Core Values</h3>
        <ul>
            <li>🎯 <strong>Customer-Centric Approach:</strong> We listen carefully and execute exactly what the client needs.</li>
            <li>💡 <strong>Innovation:</strong> Every event is an opportunity to bring something fresh and memorable.</li>
            <li>🤝 <strong>Integrity & Trust:</strong> We deliver what we promise — with transparency and professionalism.</li>
            <li>🌱 <strong>Growth:</strong> Constantly learning and adapting to newer trends in the event industry.</li>
        </ul>

        <h3>Our Achievements</h3>
        <ul>
            <li>🏆 Recognized by "Young Achievers' Club" in 2023 for creative student events.</li>
            <li>🌍 30+ corporate tie-ups and vendors across India.</li>
            <li>🎤 Organized 15+ celebrity guest events and music nights.</li>
        </ul>

        <h3>Our Future Vision</h3>
        <p>We aim to expand Eventastic to multiple cities and become a go-to name for innovative, affordable, and stress-free event solutions. Our long-term vision includes launching an event booking app and providing virtual/hybrid event experiences using the latest technology.</p>
    </section>

    <!-- Founder Info -->
    <section class="about-section">
        <h2>Founder</h2>
        <div class="team-member">
            <img src="uploads\myphoto.jpg.jpeg" alt="Founder Tanushka">
            <p><strong>Tanushka Raul</strong><br>Founder & Creative Director</p>
        </div>
        <p>Tanushka is the visionary behind Eventastic. With a passion for event planning and a creative mind, she has led the company from small college gatherings to professional stage shows and conferences. She believes every event tells a story — and she ensures it’s unforgettable.</p>
    </section>

    <!-- Team Photos -->
    <section class="about-section">
        <h2>Our Team</h2>
        <div class="team-photos">
            <div class="team-member">
                <img src="uploads\savi.jpeg" alt="Team Member 1">
                <p>Vidula Yeole<br>Event Manager</p>
            </div>
            <div class="team-member">
                <img src="uploads\om.jpeg" alt="Team Member 2">
                <p>Om Tomar<br>Logistics Head</p>
            </div>
            <div class="team-member">
                <img src="uploads\ketan.jpeg" alt="Team Member 3">
                <p>Ketan Raul<br>Design & Decor</p>
            </div>
        </div>
    </section>

    <!-- Services -->
    <section class="about-section">
        <h2>Our Services</h2>
        <ul>
            <li>🎓 College & Tech Fests</li>
            <li>🏢 Corporate Conferences</li>
            <li>💍 Wedding & Engagements</li>
            <li>🎉 Birthday Parties</li>
            <li>🎤 Stage & Audio Setup</li>
            <li>📷 Photography & Media</li>
        </ul>
    </section>

    <!-- Contact -->
    <section class="about-section">
        <h2>Contact Us</h2>
        <p><strong>Email:</strong> tanushkaraul09@gmail.com</p>
        <p><strong>Phone:</strong> 9270109728</p>
        <p><strong>Instagram:</strong> @itz_rajput__t</p>
    </section>
</div>

</body>
</html>
