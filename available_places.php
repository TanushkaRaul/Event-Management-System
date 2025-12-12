<?php
include 'config.php';
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Event Available Cities</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
    background: #f8f9fa;
    padding: 30px;
}
.event-card {
    background: #fff;
    border-radius: 10px;
    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
    padding: 20px;
    margin-bottom: 20px;
}
.btn-primary {
    background: #007bff;
    border: none;
}
.btn-primary:hover {
    background: #0056b3;
}
li {
    background: #e9f3ff;
    margin: 6px 0;
    padding: 8px 12px;
    border-radius: 5px;
    cursor: pointer;
}
li:hover {
    background: #d2e3fc;
}
.no-cities {
    color: #888;
    font-style: italic;
}
</style>
</head>
<body class="container">

<h2 class="mb-4 text-center">Available Places by Event Type</h2>

<?php
// ✅ Get event type from URL
$event_type = isset($_GET['type']) ? $_GET['type'] : '';

if (!$event_type) {
    echo "<div class='alert alert-warning text-center'>No event type selected!</div>";
    exit;
}

// ✅ Fetch events only for selected type
$stmt = $conn->prepare("SELECT * FROM destinations WHERE event_type = ?");
$stmt->bind_param("s", $event_type);
$stmt->execute();
$events = $stmt->get_result();

if ($events->num_rows > 0) {
    while ($event = $events->fetch_assoc()) {
        echo "<div class='event-card'>";
        echo "<h4 class='text-primary'>" . htmlspecialchars($event['name']) . "</h4>";
        echo "<button class='btn btn-primary btn-sm' onclick='showCities(" . $event['id'] . ")'>Show Available Places</button>";
        echo "<div id='cityList" . $event['id'] . "' class='mt-3'></div>";
        echo "</div>";
    }
} else {
    echo "<p class='text-center text-muted'>No events found for this type.</p>";
}
?>

<script>
function showCities(eventId) {
    const div = document.getElementById("cityList" + eventId);
    const eventType = "<?php echo htmlspecialchars($event_type); ?>"; // Pass same event type

    fetch(window.location.pathname + "?event_id=" + eventId + "&type=" + eventType)
        .then(res => res.text())
        .then(data => {
            const parser = new DOMParser();
            const doc = parser.parseFromString(data, "text/html");
            const cityContent = doc.getElementById("cityData");
            div.innerHTML = cityContent ? cityContent.innerHTML : "<p class='no-cities'>No cities found.</p>";
        });
}
</script>

<?php
// ✅ When event_id is passed (AJAX call)
if (isset($_GET['event_id'])) {
    $event_id = intval($_GET['event_id']);

    $sql = "SELECT city_name FROM event_locations WHERE event_id = ?";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $event_id);
    $stmt->execute();
    $result = $stmt->get_result();

    echo "<div id='cityData'>";
    if ($result->num_rows > 0) {
        echo "<h5>Available in:</h5><ul class='list-unstyled'>";
        while ($row = $result->fetch_assoc()) {
            $city = htmlspecialchars($row['city_name']);
            // ✅ Clicking city → redirects to book page
            echo "<li onclick=\"window.location.href='book.php?event_id=$event_id&city=$city'\">$city</li>";
        }
        echo "</ul>";
    } else {
        echo "<p class='no-cities'>No cities available for this event.</p>";
    }
    echo "</div>";
    exit;
}
?>

</body>
</html>
