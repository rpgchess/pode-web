Import-Module -Name Pode

Start-PodeServer {
    Add-PodeEndpoint -Address localhost -Port 8080 -Protocol Http

    Add-PodeRoute -Method Get -Path '/print' -ScriptBlock {
      Write-PodeJsonResponse -Value @{ 'value' = 'Hello, world!' }
    }

    Add-PodeRoute -Method Get -Path '/' -ScriptBlock {
      Write-PodeViewResponse -Path 'index'
    }

    Add-PodeRoute -Method Get -Path '/about' -ScriptBlock {
      Write-PodeViewResponse -Path 'about'
    }
}