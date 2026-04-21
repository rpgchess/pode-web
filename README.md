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

Para iniciar o servidor:

```powershell
.\server.ps1
```

Ou usando npm:

```powershell
npm start
```

O servidor estará disponível em: `http://localhost:8080`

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
npm test
```

## 👤 Autor

Claudio Almeida Martins

## 📄 Licença

MIT
