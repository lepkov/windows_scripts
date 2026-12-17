$TG_TOKEN = $env:TELEGRAM_BOT_TOKEN
$TG_CHAT_ID = $env:TELEGRAM_CHAT_ID
if ([string]::IsNullOrWhiteSpace($TG_TOKEN) -or [string]::IsNullOrWhiteSpace($TG_CHAT_ID)) {
    throw "Set the TELEGRAM_BOT_TOKEN and TELEGRAM_CHAT_ID environment variables first."
}
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$MESSAGE = "Hello"
$null = Invoke-RestMethod -Uri "https://api.telegram.org/bot$($TG_TOKEN)/sendMessage?chat_id=$($TG_CHAT_ID)&text=$($MESSAGE)"
