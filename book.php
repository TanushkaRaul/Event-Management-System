<?php
session_start();
include 'config.php';

// Check if user is logged in
if (!isset($_SESSION['username'])) {
    header("Location: login.php");
    exit();
}

// Fetch logged-in user details
$username = $_SESSION['username'];
$stmt = $conn->prepare("SELECT username, emailid, phone FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$user_result = $stmt->get_result();
$user = $user_result->fetch_assoc();
$stmt->close();

// Prefill event details (from Available Places click)
$prefilled_city = isset($_GET['city']) ? trim($_GET['city']) : "";
$prefilled_event_id = isset($_GET['event_id']) ? intval($_GET['event_id']) : 0;
$prefilled_event = null;

if ($prefilled_event_id > 0) {
    $stmt = $conn->prepare("SELECT id, name, event_type, amount, venue FROM destinations WHERE id = ?");
    $stmt->bind_param("i", $prefilled_event_id);
    $stmt->execute();
    $prefilled_event = $stmt->get_result()->fetch_assoc();
    $stmt->close();
}

// Handle booking submission
$message = '';
$success = false;
$last_id = 0;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $event_id = $_POST['event_id'];
    $event_date = $_POST['event_date'];
    $venue = trim($_POST['venue']);

    $stmt = $conn->prepare("SELECT name, event_type, amount FROM destinations WHERE id = ?");
    $stmt->bind_param("i", $event_id);
    $stmt->execute();
    $event_data = $stmt->get_result()->fetch_assoc();
    $stmt->close();

    $stmt = $conn->prepare("INSERT INTO booking(username, email, phone, event_name, event_type, venue, event_date, amount, payment_status)
                            VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'pending')");
    $stmt->bind_param("sssssssd",
        $user['username'],
        $user['emailid'],
        $user['phone'],
        $event_data['name'],
        $event_data['event_type'],
        $venue,
        $event_date,
        $event_data['amount']
    );

    if ($stmt->execute()) {
        $last_id = $conn->insert_id;
        $message = "Booking successful for " . $event_data['name'] . "!";
        $success = true;
    } else {
        $message = "Error: " . $stmt->error;
    }
    $stmt->close();
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Book Event</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #e3f2fd, #bbdefb);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .booking-container {
        background: #fff;
        padding: 30px 40px;
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        width: 420px;
    }
    h2 {
        text-align: center;
        color: #1a237e;
        margin-bottom: 20px;
    }
    label {
        display: block;
        margin-top: 10px;
        font-weight: 600;
        color: #333;
    }
    input {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 14px;
        box-sizing: border-box;
    }
    input[type="submit"] {
        width: 100%;
        padding: 12px;
        margin-top: 20px;
        border: none;
        border-radius: 8px;
        background: #1a73e8;
        color: #fff;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: background 0.3s;
    }
    input[type="submit"]:hover {
        background: #0b59d0;
    }
</style>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
<div class="booking-container">
    <h2>Book Event</h2>

    <form method="POST" action="">
        <label>Name:</label>
        <input type="text" value="<?= htmlspecialchars($user['username']) ?>" readonly>

        <label>Email:</label>
        <input type="email" value="<?= htmlspecialchars($user['emailid']) ?>" readonly>

        <label>Phone:</label>
        <input type="tel" value="<?= htmlspecialchars($user['phone']) ?>" readonly>

        <input type="hidden" name="event_id" value="<?= htmlspecialchars($prefilled_event['id'] ?? '') ?>">

        <label>Event Name:</label>
        <input type="text" value="<?= htmlspecialchars($prefilled_event['name'] ?? '') ?>" readonly>

        <label>Event Type:</label>
        <input type="text" value="<?= htmlspecialchars($prefilled_event['event_type'] ?? '') ?>" readonly>

        <label>City:</label>
        <input type="text" name="venue" value="<?= htmlspecialchars($prefilled_city ?: ($prefilled_event['venue'] ?? '')) ?>" readonly>

        <label>Amount:</label>
        <input type="text" value="<?= isset($prefilled_event['amount']) ? '₹ '.$prefilled_event['amount'] : '' ?>" readonly>

        <label>Event Date:</label>
        <input type="date" name="event_date" required>

        <input type="submit" value="Confirm Booking">
    </form>
</div>

<?php if ($message): ?>
<script>
<?php if ($success): ?>
Swal.fire({
  icon: 'success',
  title: '🎉 Booking Confirmed!',
  text: '<?= $message ?>',
  confirmButtonText: 'View Receipt'
}).then(() => {
    window.location.href = "payment_page.php?booking_id=<?= $last_id ?>";
});
<?php else: ?>
Swal.fire({ icon: 'error', title: 'Oops...', text: '<?= $message ?>' });
<?php endif; ?>
</script>
<?php endif; ?>
</body>
</html>
