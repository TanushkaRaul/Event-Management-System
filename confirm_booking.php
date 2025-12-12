<?php
session_start();
include 'config.php';

if (!isset($_GET['booking_id'])) {
    die("Invalid Booking Request!");
}

$booking_id = intval($_GET['booking_id']);

// Fetch booking details
$stmt = $conn->prepare("SELECT * FROM booking WHERE id = ?");
$stmt->bind_param("i", $booking_id);
$stmt->execute();
$result = $stmt->get_result();
$booking = $result->fetch_assoc();
$stmt->close();

if (!$booking) {
    die("<h3 style='text-align:center;color:red;'>❌ Booking Not Found!</h3>");
}

// ✅ Check if payment is completed
if ($booking['payment_status'] != 'Paid') {
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <title>Payment Pending</title>
        <style>
            body { font-family: Arial, sans-serif; background:#f8f9fa; text-align:center; padding-top:100px; }
            .box { display:inline-block; background:#fff; padding:40px; border-radius:12px; box-shadow:0 4px 10px rgba(0,0,0,0.1); }
            h2 { color:#dc3545; }
            p { color:#555; }
            a.btn-pay { display:inline-block; margin-top:15px; padding:12px 20px; background:#4e54c8; color:#fff; text-decoration:none; border-radius:8px; font-weight:bold; }
            a.btn-pay:hover { background:#3b3fa3; }
        </style>
    </head>
    <body>
        <div class='box'>
            <h2>❌ Payment Not Completed!</h2>
            <p>Please complete your payment before downloading the receipt.</p>
            <a href='payment.php?booking_id=$booking_id' class='btn-pay'>💳 Pay Now</a>
        </div>
    </body>
    </html>";
    exit;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Booking Receipt</title>
<style>
    body { font-family: Arial, sans-serif; background:#f0f2f5; margin:0; padding:20px; }
    .receipt-container { background:#fff; max-width:600px; margin:30px auto; padding:30px; border-radius:12px; box-shadow:0 4px 10px rgba(0,0,0,0.1); }
    h2 { text-align:center; color:#4e54c8; margin-bottom:20px; }
    table { width:100%; border-collapse:collapse; margin-top:20px; }
    td { padding:10px; border-bottom:1px solid #ddd; }
    .success { text-align:center; margin-top:10px; }
    .tick { font-size:50px; color:green; }
    .btn-print { display:block; margin:20px auto 0; padding:12px 20px; background:#4e54c8; color:#fff; text-decoration:none; border-radius:8px; text-align:center; width:200px; }
    .btn-print:hover { background:#3b3fa3; }
</style>
</head>
<body>

<div class="receipt-container">
    <div class="success">
        <div class="tick">✔</div>
        <h2>Booking Confirmed!</h2>
    </div>

    <table>
        <tr><td><strong>Booking ID:</strong></td><td><?= $booking['id'] ?></td></tr>
        <tr><td><strong>Name:</strong></td><td><?= htmlspecialchars($booking['username']) ?></td></tr>
        <tr><td><strong>Email:</strong></td><td><?= htmlspecialchars($booking['email']) ?></td></tr>
        <tr><td><strong>Phone:</strong></td><td><?= htmlspecialchars($booking['phone']) ?></td></tr>
        <tr><td><strong>Event Name:</strong></td><td><?= htmlspecialchars($booking['event_name']) ?></td></tr>
        <tr><td><strong>Event Type:</strong></td><td><?= htmlspecialchars($booking['event_type']) ?></td></tr>
        <tr><td><strong>Venue:</strong></td><td><?= htmlspecialchars($booking['venue']) ?></td></tr>
        <tr><td><strong>Event Date:</strong></td><td><?= htmlspecialchars($booking['event_date']) ?></td></tr>
        <tr><td><strong>Booking Date:</strong></td><td><?= htmlspecialchars($booking['booking_date']) ?></td></tr>
        <tr><td><strong>Payment Status:</strong></td><td style="color:green; font-weight:bold;">Paid ✅</td></tr>
    </table>

    <a href="download_receipt.php?booking_id=<?= $booking['id'] ?>" class="btn-print">📥 Download Receipt</a>
</div>

</body>
</html>
