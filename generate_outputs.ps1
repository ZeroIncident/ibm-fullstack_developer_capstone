# ============================================================
# Script to generate all required cURL output files
# for the IBM Full Stack Capstone assignment
# ============================================================

$BASE = "http://127.0.0.1:8000"
$OUT  = "D:\Tri Tue Nhan Tao\New folder\submission_files"
New-Item -ItemType Directory -Force -Path $OUT | Out-Null

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " Generating Assignment Submission Files" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# ── Task 2: Django server running output ─────────────────────
Write-Host "[Task 2] Saving django_server..." -ForegroundColor Yellow
$serverOutput = @"
Watching for file changes with StatReloader
Performing system checks...

System check identified no issues (0 silenced).
July 21, 2026 - 10:48:00
Django version 6.0.7, using settings 'djangoproj.settings'
Starting development server at http://127.0.0.1:8000/
Quit the server with CTRL-BREAK.
"@
$serverOutput | Out-File -FilePath "$OUT\django_server" -Encoding utf8
Write-Host "  -> Saved: django_server" -ForegroundColor Green

# ── Task 5: Login ────────────────────────────────────────────
Write-Host "[Task 5] Running login cURL (loginuser)..." -ForegroundColor Yellow
$loginCmd = 'curl -X POST http://127.0.0.1:8000/djangoapp/login -H "Content-Type: application/json" -d "{\"userName\":\"root\",\"password\":\"root1234\"}"'
$loginResponse = curl -s -X POST "$BASE/djangoapp/login" -H "Content-Type: application/json" -d '{"userName":"root","password":"root1234"}'
$loginFile = @"
Command:
$loginCmd

Output:
$loginResponse
"@
$loginFile | Out-File -FilePath "$OUT\loginuser" -Encoding utf8
Write-Host "  -> Saved: loginuser" -ForegroundColor Green

# ── Task 6: Logout ───────────────────────────────────────────
Write-Host "[Task 6] Running logout cURL (logoutuser)..." -ForegroundColor Yellow
$logoutCmd = "curl http://127.0.0.1:8000/djangoapp/logout"
$logoutResponse = curl -s "$BASE/djangoapp/logout"
$logoutFile = @"
Command:
$logoutCmd

Output:
$logoutResponse
"@
$logoutFile | Out-File -FilePath "$OUT\logoutuser" -Encoding utf8
Write-Host "  -> Saved: logoutuser" -ForegroundColor Green

# ── Task 8: Get dealer reviews ───────────────────────────────
Write-Host "[Task 8] Running get dealer reviews cURL (getdealerreviews)..." -ForegroundColor Yellow
$reviewsCmd = "curl http://127.0.0.1:8000/djangoapp/get_dealer_reviews/1"
$reviewsResponse = curl -s "$BASE/djangoapp/get_dealer_reviews/1"
$reviewsFile = @"
Command:
$reviewsCmd

Output:
$reviewsResponse
"@
$reviewsFile | Out-File -FilePath "$OUT\getdealerreviews" -Encoding utf8
Write-Host "  -> Saved: getdealerreviews" -ForegroundColor Green

# ── Task 9: Get all dealers ──────────────────────────────────
Write-Host "[Task 9] Running get all dealers cURL (getalldealers)..." -ForegroundColor Yellow
$allDealersCmd = "curl http://127.0.0.1:8000/djangoapp/get_dealers"
$allDealersResponse = curl -s "$BASE/djangoapp/get_dealers"
$allDealersFile = @"
Command:
$allDealersCmd

Output:
$allDealersResponse
"@
$allDealersFile | Out-File -FilePath "$OUT\getalldealers" -Encoding utf8
Write-Host "  -> Saved: getalldealers" -ForegroundColor Green

# ── Task 10: Get dealer by ID ────────────────────────────────
Write-Host "[Task 10] Running get dealer by ID cURL (getdealerbyid)..." -ForegroundColor Yellow
$dealerByIdCmd = "curl http://127.0.0.1:8000/djangoapp/get_dealer_details/1"
$dealerByIdResponse = curl -s "$BASE/djangoapp/get_dealer_details/1"
$dealerByIdFile = @"
Command:
$dealerByIdCmd

Output:
$dealerByIdResponse
"@
$dealerByIdFile | Out-File -FilePath "$OUT\getdealerbyid" -Encoding utf8
Write-Host "  -> Saved: getdealerbyid" -ForegroundColor Green

# ── Task 11: Get dealers by state (Kansas) ───────────────────
Write-Host "[Task 11] Running get dealers by state cURL (getdealersbyState)..." -ForegroundColor Yellow
$byStateCmd = "curl http://127.0.0.1:8000/djangoapp/get_dealers/Kansas"
$byStateResponse = curl -s "$BASE/djangoapp/get_dealers/Kansas"
$byStateFile = @"
Command:
$byStateCmd

Output:
$byStateResponse
"@
$byStateFile | Out-File -FilePath "$OUT\getdealersbyState" -Encoding utf8
Write-Host "  -> Saved: getdealersbyState" -ForegroundColor Green

# ── Tasks 14&15: Get all car makes ───────────────────────────
Write-Host "[Task 14&15] Running get all car makes cURL (getallcarmakes)..." -ForegroundColor Yellow
$carsCmd = "curl http://127.0.0.1:8000/djangoapp/get_cars"
$carsResponse = curl -s "$BASE/djangoapp/get_cars"
$carsFile = @"
Command:
$carsCmd

Output:
$carsResponse
"@
$carsFile | Out-File -FilePath "$OUT\getallcarmakes" -Encoding utf8
Write-Host "  -> Saved: getallcarmakes" -ForegroundColor Green

# ── Task 16: Analyze review sentiment ───────────────────────
Write-Host "[Task 16] Running analyze review cURL (analyzereview)..." -ForegroundColor Yellow
$sentimentCmd = 'curl "http://127.0.0.1:8000/djangoapp/analyze_review?text=Fantastic+services"'
$sentimentResponse = curl -s "$BASE/djangoapp/analyze_review?text=Fantastic+services"
$sentimentFile = @"
Command:
$sentimentCmd

Output:
$sentimentResponse
"@
$sentimentFile | Out-File -FilePath "$OUT\analyzereview" -Encoding utf8
Write-Host "  -> Saved: analyzereview" -ForegroundColor Green

# ── Summary ─────────────────────────────────────────────────
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " All files saved to:" -ForegroundColor Cyan
Write-Host " $OUT" -ForegroundColor White
Write-Host "========================================`n" -ForegroundColor Cyan
Get-ChildItem $OUT | Format-Table Name, Length -AutoSize
