<?php
include 'config.php';

$search = "";
if (isset($_GET['search'])) {
    $search = $_GET['search'];
}


if (!empty($search)) {
    $stmt = $conn->prepare("SELECT * FROM destinations WHERE event_type='concert' AND name LIKE ?");
    $like = "%$search%";
    $stmt->bind_param("s", $like);
    $stmt->execute();
    $result = $stmt->get_result();
} else {
    $result = $conn->query("SELECT * FROM destinations WHERE event_type='concert'");
}
?>

<html>
<head>
<title>Concerts Events</title>
<style>
    body {
        font-family: "Poppins", sans-serif;
        margin: 0;
        padding: 0;
        background: #f4f6f9;
    }
    h1 {
        text-align: center;
        padding: 25px;
        font-size: 2.2rem;
        color: #333;
        letter-spacing: 1px;
    }
    .search-box {
        text-align: center;
        margin: 20px auto;
    }
    .search-box input {
        padding: 10px 15px;
        width: 250px;
        border: 1px solid #ccc;
        border-radius: 25px;
        outline: none;
        font-size: 0.95rem;
    }
    .search-box button {
        padding: 10px 20px;
        border: none;
        border-radius: 25px;
        background: #3498db;
        color: #fff;
        font-size: 0.95rem;
        cursor: pointer;
        margin-left: 10px;
        transition: 0.3s;
    }
    .search-box button:hover {
        background: #2980b9;
    }
    .grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 30px;
        max-width: 1200px;
        margin: 30px auto;
        padding: 0 20px;
    }
    .card {
        background: rgba(255,255,255,0.9);
        border-radius: 15px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        overflow: hidden;
        text-align: center;
        transition: all 0.3s ease-in-out;
        backdrop-filter: blur(10px);
    }
    .card:hover {
        transform: translateY(-8px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }
    .card img {
        width: 100%;
        height: 220px;
        object-fit: cover;
        border-bottom: 4px solid #f39c12;
    }
    .card h2 {
        margin: 15px 0 8px;
        font-size: 1.4rem;
        color: #2c3e50;
    }
    .card p {
        font-size: 0.95rem;
        color: #555;
        padding: 0 15px 20px;
        line-height: 1.5;
    }
    .btn-group {
        display: flex;
        justify-content: center;
        gap: 15px;
        padding-bottom: 20px;
    }
    .btn {
        padding: 10px 20px;
        border-radius: 30px;
        text-decoration: none;
        font-weight: 500;
        transition: all 0.3s;
        font-size: 0.95rem;
    }
    .btn-view {
        background: #3498db;
        color: #fff;
        box-shadow: 0 4px 10px rgba(52,152,219,0.3);
    }
    .btn-view:hover {
        background: #2980b9;
        transform: scale(1.05);
    }
    .btn-book {
        background: #e67e22;
        color: #fff;
        box-shadow: 0 4px 10px rgba(230,126,34,0.3);
    }
    .btn-book:hover {
        background: #d35400;
        transform: scale(1.05);
    }
    .btn-available { background:#27ae60; color:#fff; }
    .btn-available:hover { background:#1e8449; transform:scale(1.05); 
    }
</style>
</head>
<body>
    <h1>Concerts Events</h1>
    <div class="grid">
    <?php if ($result->num_rows > 0): ?>
        <?php while($row = $result->fetch_assoc()): ?>
            <div class="card">
                <img src="admin/<?= htmlspecialchars($row['image']) ?>" alt="<?= htmlspecialchars($row['name']) ?>">
                <h2><?= htmlspecialchars($row['name']) ?></h2>
                <p><?= htmlspecialchars($row['description']) ?></p>
                <div class="btn-group">
                    
                    <a href="available_places.php?type=<?= urlencode($row['event_type']) ?>" class="btn btn-available">Available Places</a>

                </div>
            </div>
        <?php endwhile; ?>
    <?php else: ?>
        <p style="text-align:center; color:#888;">No destinations found for your search.</p>
    <?php endif; ?>
    </div>
</body>
</html>
