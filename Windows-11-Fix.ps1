#this is a basic script to fix problems with windows 11 and windows server 2025.

#first priority is to fix the most blatant problem, aligning the taskbar to the left, this isn't an apple machine
$adv = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
Set-ItemProperty -Path $adv -Name TaskbarAl -Value 0 -PropertyType DWord

#next disablng bing search in the taskbar search box
$exp = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'
New-Item -Path $exp -Force | Out-Null
Set-ItemProperty -Path $exp -Name DisableSearchBoxSuggestions -Value 1 -Type DWord

#Restarts Windows Explorer
Stop-Process -Name explorer -Force; 
Start-Process explorer.exe;

#checks if chrome is installed, if not installs chrome, may be replaced with a different browser, but for now anything is better than edge
$chrome = @(
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
)

if ($chrome | Where-Object { Test-Path $_ }) {
    Write-Host "Google Chrome is installed."
}
else {
    Write-Host "Google Chrome is not installed. Installing now."
    winget install --id Google.Chrome -e --silent --accept-package-agreements --accept-source-agreements
}
