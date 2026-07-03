$wc = New-Object System.Net.WebClient
$wc.Headers.Add("Content-Type","application/json")
$body = '{"metadata":{"timeStampUtc":"2026-06-18T14:00:00.000"},"data":{"lenderEntityId":"HOOPP","lenderParentId":"HOOPP","borrowerEntityId":"SEB","borrowerParentId":"SEB","inventoryDate":"2026-06-18","availabilities":[{"securityIdentifiers":[{"idType":"ISIN","idValue":"CA7800871021"}],"securityDescription":"RBC","country":"CA","currency":"CAD","assetClass":"Equity","availableQuantity":1000,"marketPrice":100,"collateralType":"CASH"}]}}'
$result = $wc.UploadString("http://localhost:5116/api/push-lists","POST",$body)
Write-Host $result
