<?php
session_start();
require('fpdf/fpdf.php');
include 'config.php'; // Database connection

// ----- CONFIG -----
$companyName = "Raul Events";
$companyAddress = "Address Bali Mandir Panchavti, Nashik - 430003";
$companyPhone = "Phone: 9270109728";
$logoPath = 'logo.png';

// ----- Get User & Booking -----
if(!isset($_SESSION['username'])){
    die("User not logged in!");
}
$customer = $_SESSION['username'];

// Get booking_id from GET
$booking_id = isset($_GET['booking_id']) ? intval($_GET['booking_id']) : 0;
if($booking_id <= 0){
    die("Invalid booking ID!");
}

// Fetch booking from DB
$stmt = $conn->prepare("SELECT event_name, amount, event_date FROM booking WHERE id=? AND username=?");
$stmt->bind_param("is", $booking_id, $customer);
$stmt->execute();
$result = $stmt->get_result();
if($result->num_rows == 0){
    die("Booking not found for this user!");
}
$row = $result->fetch_assoc();
$eventName = $row['event_name'];
$amount = $row['amount'];
$eventDate = date('d-m-Y', strtotime($row['event_date']));

$rupee = chr(8377); // ₹ symbol
$amountFormatted = "Rs. " . number_format($amount, 2);
$receiptNo = 'REC-' . $booking_id;

// ---------- FPDF ----------
$pdf = new FPDF('P','mm','A4');
$pdf->AddPage();

// Logo & Header
if(file_exists($logoPath)){
    $pdf->Image($logoPath,10,10,30);
    $pdf->SetXY(45,12);
}else{
    $pdf->SetXY(10,12);
}
$pdf->SetFont('Arial','B',14);
$pdf->Cell(0,8,$companyName,0,1,'R');
$pdf->SetFont('Arial','',10);
$pdf->Cell(0,6,$companyAddress,0,1,'R');
$pdf->Cell(0,6,$companyPhone,0,1,'R');
$pdf->Ln(10);

// Receipt Title
$pdf->SetFont('Arial','B',16);
$pdf->Cell(0,10,'Payment Receipt',0,1,'C');
$pdf->Ln(4);

// Basic Info
$pdf->SetFont('Arial','',12);
$pdf->Cell(100,7,"Receipt No: ".$receiptNo,0,0,'L');
$pdf->Cell(0,7,"Date: ".date('d-m-Y'),0,1,'R');
$pdf->Ln(6);

// Customer Details
$pdf->SetFont('Arial','B',12);
$pdf->Cell(40,8,'Customer Name:',0,0);
$pdf->SetFont('Arial','',12);
$pdf->Cell(0,8,$customer,0,1);

$pdf->SetFont('Arial','B',12);
$pdf->Cell(40,8,'Event Name:',0,0);
$pdf->SetFont('Arial','',12);
$pdf->Cell(0,8,$eventName,0,1);

$pdf->SetFont('Arial','B',12);
$pdf->Cell(40,8,'Event Date:',0,0);
$pdf->SetFont('Arial','',12);
$pdf->Cell(0,8,$eventDate,0,1);

$pdf->SetFont('Arial','B',12);
$pdf->Cell(40,8,'Amount Paid:',0,0);
$pdf->SetFont('Arial','',12);
$pdf->Cell(0,8,$amountFormatted,0,1);
$pdf->Ln(10);

// Total Summary
$pdf->SetFont('Arial','B',13);
$pdf->Cell(130,8,'Total:',0,0,'R');
$pdf->SetFont('Arial','B',14);
$pdf->Cell(40,8,$amountFormatted,0,1,'R');
$pdf->Ln(20);


// Footer
$pdf->SetFont('Arial','I',10);
$pdf->Cell(0,6,'Thank you for booking with Raul Events!',0,1,'C');


// Output PDF
$pdf->Output('I','receipt_'.$receiptNo.'.pdf');
?>
