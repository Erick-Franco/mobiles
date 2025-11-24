# Script para obtener SHA-1 del keystore de debug de Android
# Este SHA-1 es necesario para configurar Google Sign-In en Firebase

$keystorePath = "$env:USERPROFILE\.android\debug.keystore"

Write-Host "🔍 Buscando keystore de debug en: $keystorePath" -ForegroundColor Cyan

if (Test-Path $keystorePath) {
    Write-Host "✅ Keystore encontrado!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Información del keystore:" -ForegroundColor Yellow
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
    
    # Buscar keytool en posibles ubicaciones
    $keytoolPaths = @(
        "C:\Program Files\Java\jdk*\bin\keytool.exe",
        "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe",
        "C:\Program Files\Eclipse Adoptium\jdk*\bin\keytool.exe"
    )
    
    $keytoolFound = $false
    foreach ($pattern in $keytoolPaths) {
        $keytool = Get-ChildItem -Path $pattern -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($keytool) {
            Write-Host "✅ Keytool encontrado en: $($keytool.FullName)" -ForegroundColor Green
            Write-Host ""
            
            # Ejecutar keytool
            & $keytool.FullName -list -v -keystore $keystorePath -alias androiddebugkey -storepass android -keypass android
            
            $keytoolFound = $true
            break
        }
    }
    
    if (-not $keytoolFound) {
        Write-Host "❌ No se encontró keytool en las ubicaciones comunes" -ForegroundColor Red
        Write-Host ""
        Write-Host "📝 Solución alternativa:" -ForegroundColor Yellow
        Write-Host "1. Busca 'keytool.exe' en tu computadora" -ForegroundColor White
        Write-Host "2. Ejecuta este comando manualmente:" -ForegroundColor White
        Write-Host ""
        Write-Host '   keytool -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android' -ForegroundColor Cyan
        Write-Host ""
        Write-Host "3. Busca la línea que dice 'SHA1:' y copia ese valor" -ForegroundColor White
    }
    
} else {
    Write-Host "❌ No se encontró el keystore de debug" -ForegroundColor Red
    Write-Host ""
    Write-Host "📝 El keystore se crea automáticamente la primera vez que ejecutas la app en Android" -ForegroundColor Yellow
    Write-Host "   Ejecuta 'flutter run' primero y luego vuelve a ejecutar este script" -ForegroundColor White
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
Write-Host "📌 Una vez que tengas el SHA-1:" -ForegroundColor Yellow
Write-Host "1. Ve a Firebase Console → Configuración del proyecto" -ForegroundColor White
Write-Host "2. Baja hasta 'Tus apps' → Tu app Android" -ForegroundColor White
Write-Host "3. Haz clic en 'Agregar huella digital'" -ForegroundColor White
Write-Host "4. Pega tu SHA-1" -ForegroundColor White
Write-Host "5. Descarga el nuevo google-services.json" -ForegroundColor White
Write-Host "6. Reemplázalo en android/app/google-services.json" -ForegroundColor White
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Gray
