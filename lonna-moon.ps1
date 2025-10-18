# ===============================
# PowerShell Script: Setup Lonna's Moon Memorial Page and Zip Folder
# ===============================

# Define base folder
$baseFolder = "C:\LonnasMoon"
$zipPath = "C:\LonnasMoon.zip"

$folders = @(
    "assets\images",
    "assets\audio",
    "js",
    "css",
    "data",
    "dylan_lingocode"  # Placeholder for DyerLingo scripts
)

# --------------------------
# Step 1: Create folder structure
# --------------------------
foreach ($folder in $folders) {
    $path = Join-Path $baseFolder $folder
    if (-Not (Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
    }
}

# --------------------------
# Step 2: Create sample JSON files
# --------------------------
$chaptersJson = @"
[
  {
    "id": "lonnas_moon",
    "title": "Lonna's Moon",
    "content": "Lonna gazed at the crescent moon, feeling the pull of ancient memories...",
    "audio": { "name": "lonnas_moon_audio", "src": "assets/audio/lonnas_moon.mp3", "loop": false },
    "planet_orbit": 120,
    "glow": 1.5,
    "tribute": true
  },
  {
    "id": "chapter_two",
    "title": "The Cosmic Drift",
    "content": "Stars whispered secrets as the ship drifted through nebulae...",
    "audio": { "name": "cosmic_drift_audio", "src": "assets/audio/cosmic_drift.mp3", "loop": false },
    "planet_orbit": 180,
    "glow": 1.2,
    "tribute": false
  }
]
"@
Set-Content -Path (Join-Path $baseFolder "data\chapters.json") -Value $chaptersJson -Encoding UTF8

$itemsJson = @"
[
  {
    "id": "moon_photo_01",
    "name": "Moonlit Portrait",
    "image": "assets/images/moon_photo_01.jpg",
    "price": 25.00,
    "currency": "USD",
    "auto_logistics": true,
    "generated_by_ai": true,
    "tribute_for": "Lonna Moon Marie"
  }
]
"@
Set-Content -Path (Join-Path $baseFolder "data\items.json") -Value $itemsJson -Encoding UTF8

$donationsJson = @"
[
  {
    "id": "donation_001",
    "amount": 10.00,
    "currency": "USD",
    "tribute_for": "Lonna Moon Marie",
    "donor_name": "Anonymous"
  }
]
"@
Set-Content -Path (Join-Path $baseFolder "data\donations.json") -Value $donationsJson -Encoding UTF8

# --------------------------
# Step 3: Create placeholder JS and CSS files
# --------------------------

$shippingJs = @"
// Placeholder for FedEx/UPS/USPS API integration
export async function calculateShipping(item, userLocation) {
    // TODO: call FedEx / UPS / USPS APIs
    return { carrier: 'UPS', service: 'Ground', cost: 12.50, estimated_days: 3 };
}
"
Set-Content -Path (Join-Path $baseFolder "js\shipping.js") -Value $shippingJs -Encoding UTF8

$mainJs = @"
import { calculateShipping } from './shipping.js';
console.log('Lonna\'s Moon page loaded');

async function demoShipping() {
    const exampleItem = { id: 'moon_photo_01', price: 25.00 };
    const shipping = await calculateShipping(exampleItem, { zip: '90210' });
    console.log('Shipping calculated:', shipping);
}
demoShipping();
"
Set-Content -Path (Join-Path $baseFolder "js\main.js") -Value $mainJs -Encoding UTF8

$cssFile = @"
body { font-family: Arial, sans-serif; background-color: #0b0b2a; color: #e0e0ff; margin: 0; padding: 0; }
h1 { text-align: center; margin-top: 50px; color: #a0f0ff; }
"@
Set-Content -Path (Join-Path $baseFolder "css\styles.css") -Value $cssFile -Encoding UTF8

$indexHtml = @"
<!DOCTYPE html>
<html lang='en'>
<head>
<meta charset='UTF-8'>
<meta name='viewport' content='width=device-width, initial-scale=1.0'>
<title>Lonna's Moon Memorial</title>
<link rel='stylesheet' href='css/styles.css'>
<script type='module' src='js/main.js'></script>
</head>
<body>
<h1>Welcome to Lonna's Moon Memorial</h1>
<p>Interactive chapters, tribute items, and donations will appear here.</p>
</body>
</html>
"@
Set-Content -Path (Join-Path $baseFolder "index.html") -Value $indexHtml -Encoding UTF8

# --------------------------
# Step 4: Zip the folder
# --------------------------
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
Compress-Archive -Path $baseFolder\* -DestinationPath $zipPath

Write-Host "✅ Lonna's Moon folder created at $baseFolder"
Write-Host "✅ Folder also zipped at $zipPath"
Write-Host "Ready to upload to Cloudflare Pages"
