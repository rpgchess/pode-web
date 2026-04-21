# Pode Web

Um servidor web simples construído com PowerShell usando o framework Pode.

## 📋 Descrição

Este projeto é um servidor web básico que demonstra o uso do framework Pode no PowerShell. O servidor fornece rotas HTTP simples, incluindo uma API JSON e páginas HTML renderizadas.

## 🚀 Tecnologias

- **PowerShell**
- **Pode Framework** - Framework web para PowerShell
- HTML/CSS para as views

## 🔧 Funcionalidades

### Rotas disponíveis:

- **GET /** - Página inicial (index.html)
- **GET /about** - Página sobre (about.html)
- **GET /print** - Endpoint API que retorna JSON com "Hello, world!"

## 📦 Instalação

### Pré-requisitos

- PowerShell 5.1 ou superior (ou PowerShell Core 6+)
- Módulo Pode instalado

### Instalação do Pode

```powershell
Install-Module -Name Pode -Scope CurrentUser
```

### Instalando dependências do projeto

```powershell
yarn install
```

Ou usando o script npm:

```powershell
npm run install
```

## ▶️ Execução

## ▶️ Execução

### Pré-requisitos

Certifique-se de ter o módulo Pode instalado:

```powershell
# Verificar se Pode está instalado
Get-Module -Name Pode -ListAvailable

# Instalar Pode (se necessário)
Install-Module -Name Pode -Scope CurrentUser -Force

# Importar módulo
Import-Module Pode
```

### Opção 1: Executar diretamente

```powershell
# Navegar até o diretório
cd pode-web

# Executar o servidor
.\server.ps1

# Ou com PowerShell Core
pwsh ./server.ps1
```

### Opção 2: Usando npm scripts

```powershell
# Iniciar servidor
npm start

# Executar testes
npm test

# Build (se configurado)
npm run build
```

### Opção 3: PowerShell ISE

1. Abrir `server.ps1` no PowerShell ISE
2. Pressionar **F5** para executar
3. Acessar http://localhost:8080

O servidor estará disponível em: **http://localhost:8080**

## 📁 Estrutura do Projeto

```
pode-web/
├── server.ps1          # Arquivo principal do servidor
├── package.json        # Configurações e scripts npm
├── views/              # Templates HTML
│   ├── index.html
│   └── about.html
├── public/             # Arquivos estáticos
│   └── styles/
│       └── main.css
└── scripts/            # Scripts auxiliares
    └── api-ping.ps1
```

## 🧪 Testes

```powershell
# Executar testes Pester
npm test

# Ou diretamente
Invoke-Pester ./tests/*.ps1

# Com cobertura
Invoke-Pester -CodeCoverage .\server.ps1
```

## 📚 Exemplos de Código

### Exemplo de Rota Simples

```powershell
# server.ps1
Start-Pode -Threads 2 {
    # Adicionar endpoint
    Add-PodeEndpoint -Address localhost -Port 8080 -Protocol Http
    
    # Rota GET simples
    Add-PodeRoute -Method Get -Path '/' -ScriptBlock {
        Write-PodeViewResponse -Path 'index.html'
    }
    
    # Rota GET com parâmetro
    Add-PodeRoute -Method Get -Path '/user/:id' -ScriptBlock {
        param($WebEvent)
        $userId = $WebEvent.Parameters['id']
        Write-PodeJsonResponse -Value @{ id = $userId; name = 'User' }
    }
    
    # Rota POST
    Add-PodeRoute -Method Post -Path '/api/data' -ScriptBlock {
        param($WebEvent)
        $data = $WebEvent.Data
        Write-PodeJsonResponse -Value @{ success = $true; data = $data }
    }
}
```

### Servir Arquivos Estáticos

```powershell
# Adicionar rota estática
Add-PodeStaticRoute -Path '/static' -Source './public'

# Acessar: http://localhost:8080/static/styles/main.css
```

### Middleware Personalizado

```powershell
# Adicionar middleware de logging
Add-PodeMiddleware -Name 'Logger' -ScriptBlock {
    param($WebEvent)
    Write-Host "$($WebEvent.Method) $($WebEvent.Path)"
}

# Middleware de autenticação
Add-PodeMiddleware -Name 'Auth' -ScriptBlock {
    param($WebEvent)
    if (-not $WebEvent.Headers['Authorization']) {
        Set-PodeResponseStatus -Code 401
        return $false
    }
    return $true
}
```

## 💡 Conceitos Demonstrados

- **Pode Framework**: Web server framework para PowerShell
- **Routing**: Definição de rotas HTTP (GET, POST, PUT, DELETE)
- **View Rendering**: Renderização de templates HTML
- **JSON APIs**: Endpoints REST retornando JSON
- **Static Files**: Servir arquivos estáticos (CSS, JS, images)
- **Middleware**: Pipeline de processamento de requisições
- **PowerShell Scripting**: Lógica de negócio em PowerShell

## ⚙️ Melhorias Implementadas

### ✅ Configuração
- **EditorConfig** adicionado para encoding UTF-8
- PowerShell configurado com BOM
- Indentação padronizada

### ✅ Documentação
- README expandido com 3 formas de executar
- Exemplos de código do Pode Framework
- Rotas GET/POST documentadas
- Middleware explicado
- Conceitos técnicos listados
- Comandos de teste Pester

## 🚀 Melhorias Futuras

- [ ] Adicionar autenticação (OAuth, JWT)
- [ ] Implementar sessions
- [ ] Adicionar template engine (Pode.Web)
- [ ] WebSocket support
- [ ] Rate limiting
- [ ] CORS configuration
- [ ] HTTPS/SSL support
- [ ] Docker containerization
- [ ] Logging avançado (file, database)
- [ ] Health check endpoint

## 🔗 Links Úteis

- [Pode Framework](https://badgerati.github.io/Pode/)
- [Pode Documentation](https://badgerati.github.io/Pode/Getting-Started/Installation/)
- [Pode GitHub](https://github.com/Badgerati/Pode)
- [PowerShell Gallery](https://www.powershellgallery.com/packages/Pode)
- [Pester Testing](https://pester.dev/)

## 👤 Autor

Claudio Almeida Martins

## 📄 Licença

MIT
