# send_alert.ps1.example
# Template file - copy this to send_alert.ps1 and fill in your own details.
# send_alert.ps1 (the real one) should NEVER be pushed to GitHub - it's in .gitignore

$From = "your_email@gmail.com"
$To = "your_email@gmail.com"
$Subject = "ALERT: Daily Sales Report FAILED"
$SmtpServer = "smtp.gmail.com"
$SmtpPort = 587
$AppPassword = "your-16-char-app-password"    # Generate from Google Account > Security > App Passwords

$Body = Get-Content "C:\Scripts\output_log.txt" -Raw

$SecurePassword = ConvertTo-SecureString $AppPassword -AsPlainText -Force
$Credential = New-Object System.Management.Automation.PSCredential ($From, $SecurePassword)

try {
    Send-MailMessage -From $From -To $To -Subject $Subject -Body $Body `
        -SmtpServer $SmtpServer -Port $SmtpPort -UseSsl -Credential $Credential -ErrorAction Stop
    Write-Host "SUCCESS: Email sent successfully!"
}
catch {
    Write-Host "FAILED: Email could not be sent."
    Write-Host "Error details: $($_.Exception.Message)"
}
