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

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $upi_id = $_POST['upi_id'];
    $account_no = $_POST['account_no'];

    // Payment complete -> update status
    $conn->query("UPDATE booking SET payment_status = 'Paid' WHERE id = $booking_id");

    // Redirect to receipt
    header("Location: download_receipt.php?booking_id=" . $booking_id . "&upi=" . urlencode($upi_id) . "&acc=" . urlencode($account_no));
    exit;
}
?>

<html>
<head>
<title>Payment Details</title>
<style>
body { font-family: Arial; background:#eef1f4; display:flex; justify-content:center; align-items:center; height:100vh; margin:0; }
.container { background:white; padding:30px; border-radius:12px; box-shadow:0 3px 10px rgba(0,0,0,0.1); width:420px; }
h2 { text-align:center; }
input {
    width:100%; padding:10px; margin-bottom:10px;
    border:1px solid #ccc; border-radius:5px; font-size:15px;
}
button {
    width:100%; padding:12px; border:none; border-radius:6px;
    background-color:#007bff; color:white; font-size:16px; font-weight:bold; cursor:pointer;
}
button:hover { background-color:#0069d9; }
</style>
</head>
<body>
<div class="container">
    <h2>Enter Payment Details</h2>
    <p><strong>Event:</strong> <?= htmlspecialchars($booking['event_name']) ?></p>
    <p><strong>Amount to Pay:</strong> ₹<?= htmlspecialchars($booking['amount']) ?></p>

    <form method="POST">
        <label>Account Number:</label>
        <input type="text" name="account_no" required placeholder="Enter your bank account number">

        <label>UPI ID:</label>
        <input type="text" name="upi_id" required placeholder="example@upi">

        <button type="submit">Submit Payment</button>
    </form>
</div>
</body>
</html>
