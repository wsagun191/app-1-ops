param(
    [int]$AppId
)

$ErrorActionPreference = "Stop"

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"

$response = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "AppId: $AppId"
Write-Output "Liczba aktywnych graczy: $($response.response.player_count)"
