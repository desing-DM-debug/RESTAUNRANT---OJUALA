# Ruta completa del archivo .env
$envFile = Join-Path -Path (Get-Location) -ChildPath ".env"

# Contenido de las variables
$envContent = @"
ADMIN_EMAIL=dariamalberto@gmail.com
ADMIN_PASSWORD=admin123
PORT=3001
NODE_ENV=development
DB_PATH=./data/ajuala.db
MAILTRAP_USER=desing-DM-debug
MAILTRAP_PASS=@guerrero2345
SMTP_HOST=smtp.mailtrap.io
SMTP_PORT=587
SMTP_USER=desing-DM-debug
SMTP_PASS=@guerrero2345
SENDGRID_API_KEY=044d337ccee69b4f1f25770f6d064267
JWT_SECRET=mi-clave-super-secreta-aleatorio-12345-proyecto-2024
JWT_EXPIRE=7d
"@

# Crear el archivo .env (si no existe) con permisos de administrador si es necesario
if (-not (Test-Path $envFile)) {
    try {
        $envContent | Set-Content -Path $envFile -Force
        Write-Host ".env creado correctamente en $envFile"
    } catch {
        Write-Error "No se pudo crear .env. Intenta ejecutar PowerShell como administrador."
        exit
    }
} else {
    Write-Host ".env ya existe, se actualizará su contenido"
    $envContent | Set-Content -Path $envFile -Force
}

# Cargar las variables en el entorno de PowerShell
Get-Content $envFile | ForEach-Object {
    if ($_ -match "^\s*([^=]+)=(.*)$") {
        $name = $matches[1].Trim()
        $value = $matches[2].Trim()
        [System.Environment]::SetEnvironmentVariable($name, $value, "Process")
        Write-Host "Variable de entorno cargada: $name"
    }
}

Write-Host "Todas las variables de .env están cargadas en el entorno de PowerShell para este proceso."
# Fin del script
--- a/vscode-chat-code-block://cb642958-0e70-4a31