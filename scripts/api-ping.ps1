Import-Module -Name Pode

Start-PodeServer {
  Add-PodeEndpoint -Address localhost -Port 8080 -Protocol http -Force

  New-PodeLoggingMethod -Terminal | Enable-PodeErrorLogging -Levels @("Error","Warning")

  Add-PodeRoute -Method Get -Path '/ping' -ScriptBlock {
    Write-PodeJsonResponse -Value @{ 'value' = 'pong' }
  }
}