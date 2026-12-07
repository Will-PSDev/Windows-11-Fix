#this is a basic script to fix problems with windows 11 and windows server 2025.

#first priority is to fix the most blatant problem, aligning the taskbar to the left, this isn't an apple machine
$adv = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
Set-ItemProperty -Path $adv -Name TaskbarAl -Value 0 -Type DWord

#next disablng bing search in the taskbar search box
$exp = 'HKCU:\Software\Policies\Microsoft\Windows\Explorer'
New-Item -Path $exp -Force | Out-Null
Set-ItemProperty -Path $exp -Name DisableSearchBoxSuggestions -Value 1 -Type DWord

#install chrome, may be replaced with a different browser, but for now anything is better than edge
winget install Google.Chrome


