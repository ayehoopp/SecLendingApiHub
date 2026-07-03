$wc = New-Object System.Net.WebClient
$wc.Headers.Add("Content-Type","application/json")

# 1. POST RFQ (HOOPP borrower -> SEB lender)
$rfq = '{"metadata":{"timeStampUtc":"2026-06-19T09:00:00.000"},"data":{"borrowerEntityId":"HOOPP","borrowerParentId":"HOOPP","lenderEntityId":"SEB","lenderParentId":"SEB","requestForQuotes":[{"securityIdentifiers":[{"idType":"ISIN","idValue":"US14894J1016"},{"idType":"TICKER","idValue":"CAVA"}],"country":"US","collateralType":"NON-CASH","bidRate":50.25,"bidQuantity":50000,"settlementType":"DVP"}]}}'
Write-Host "=== POST RFQ ==="
$rfqResult = $wc.UploadString("http://localhost:5116/api/request-for-quotes","POST",$rfq)
Write-Host $rfqResult

# 2. POST Recall (HOOPP lender -> SEB borrower)
$wc.Headers.Add("Content-Type","application/json")
$recall = '{"metadata":{"timeStampUtc":"2026-06-19T11:00:00.000"},"data":{"lenderEntityId":"HOOPP","lenderParentId":"HOOPP","borrowerEntityId":"SEB","borrowerParentId":"SEB","securityIdentifiers":[{"idType":"ISIN","idValue":"US14894J1016"},{"idType":"TICKER","idValue":"CAVA"}],"country":"US","transactionType":"RECALL","quantity":5000,"settlementDate":"2026-06-20","reasonCode":"PORTFOLIO_REBALANCE"}}'
Write-Host "`n=== POST RECALL ==="
$recallResult = $wc.UploadString("http://localhost:5116/api/recalls","POST",$recall)
Write-Host $recallResult

# 3. Check stats
Write-Host "`n=== STATS ==="
$stats = (New-Object System.Net.WebClient).DownloadString("http://localhost:5116/api/admin/stats")
Write-Host $stats
