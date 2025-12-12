<?php
include 'config.php';

if (!isset($_GET['booking_id'])) {
    die("Invalid Request!");
}

$booking_id = intval($_GET['booking_id']);
$result = $conn->query("SELECT * FROM booking WHERE id = $booking_id");
$booking = $result->fetch_assoc();

if (!$booking) {
    die("Booking not found!");
}

if ($booking['payment_status'] == 'Paid') {
    header("Location: confirm_booking.php?booking_id=" . $booking_id);
    exit;
}
?>

<html>
<head>
<title>Make Payment</title>
<style>
body { font-family: Arial; background:#f0f2f5; display:flex; justify-content:center; align-items:center; height:100vh; margin:0; }
.container { background:white; padding:30px; border-radius:12px; box-shadow:0 3px 10px rgba(0,0,0,0.1); width:400px; }
h2 { text-align:center; }
button {
    width:100%; padding:12px; border:none; border-radius:6px;
    background-color:#4CAF50; color:white; font-size:16px; font-weight:bold; cursor:pointer;
}
button:hover { background-color:#45a049; }
</style>
</head>
<body>
<div class="container">
    <h2>Complete Your Payment</h2>
    <p><strong>Event:</strong> <?= htmlspecialchars($booking['event_name']) ?></p>
    <p><strong>Venue:</strong> <?= htmlspecialchars($booking['venue']) ?></p>
    <p><strong>Amount:</strong> ₹<?= htmlspecialchars($booking['amount']) ?></p>
    <p><strong>Status:</strong> <?= htmlspecialchars($booking['payment_status']) ?></p>

    <?php if ($booking['payment_status'] == 'Pending'): ?>
        <form method="get" action="ac.php">
            <input type="hidden" name="booking_id" value="<?= $booking_id ?>">
            <button type="submit">Pay Now</button>
        </form>
    <?php else: ?>
        <button disabled>Already Paid</button>
    <?php endif; ?>
</div>
</body>
</html>
