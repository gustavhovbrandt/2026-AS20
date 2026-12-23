# Visar de 4 senaste Defender-loggarna
# 1116 = hot hittat, 1117 = hot hanterat
$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id      = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

Write-Host "=== Windows Defender Telemetri (Event ID 1116 & 1117) ===" -ForegroundColor Cyan

if ($events) {
    $events | Format-List TimeCreated, Id, Message
} else {
    Write-Host "Inga loggar hittades. Starta av-test.py och testa igen." -ForegroundColor Red
}