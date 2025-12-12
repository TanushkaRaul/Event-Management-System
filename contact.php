<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Us - Eventastic</title>
    <link rel="stylesheet" href="contact.css">
</head>
<body>

<script>
    function showMessage(event) {
        event.preventDefault();
        document.getElementById("contact-popup").style.display = "flex";
        document.querySelector(".contact-form").reset();
    }

    function closePopup() {
        document.getElementById("contact-popup").style.display = "none";
    }
</script>

<div class="contact-container">
    <h1>Contact Us</h1>
    <p class="tagline">We’d love to hear from you!</p>

    <div class="form-box">
        <form action="#" method="POST" class="contact-form" onsubmit="showMessage(event)">
            <label for="name">Your Name:</label>
            <input type="text" id="name" name="name" required>

            <label for="email">Your Email:</label>
            <input type="email" id="email" name="email" required>

            <label for="message">Your Message:</label>
            <textarea id="message" name="message" rows="5" required></textarea>

            <button type="submit">Send Message</button>
        </form>
    </div>

    <!-- Popup -->
    <div id="contact-popup" class="popup">
        <div class="popup-content">
            <h3>✅ Thank You!</h3>
            <p>Your message has been sent successfully.</p>
            <button onclick="closePopup()">Close</button>
        </div>
    </div>
</div>

</body>
</html>
