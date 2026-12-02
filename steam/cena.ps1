$ErrorActionPreference = 'Stop'

$url = "https://store.steampowered.com/api/appdetails?appids=620&cc=pl"
$response = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

$cena = $response.'620'.data.price_overview

if (-not $cena) {
    throw "Brak ceny w odpowiedzi Steam."
}

$kwota = $cena.final / 100
"$kwota $($cena.currency)"
