Write-Host "=== 1. RUNNING CAP:SYNC ==="
Set-Location "C:\Users\laksh\OneDrive\projects\SVCC\frontend"
npm run cap:sync

Write-Host "=== 2. RUNNING GRADLEW ASSEMBLEDEBUG ==="
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
Set-Location "C:\Users\laksh\OneDrive\projects\SVCC\frontend\android"
.\gradlew assembleDebug

Write-Host "=== 3. COPYING APK TO DESKTOP ==="
$apkSrc = "C:\Users\laksh\OneDrive\projects\SVCC\frontend\android\app\build\outputs\apk\debug\app-debug.apk"
$desktop1 = "C:\Users\laksh\OneDrive\Desktop\AuraCold-Connect.apk"
$desktop2 = "C:\Users\laksh\Desktop\AuraCold-Connect.apk"

if (Test-Path $apkSrc) {
    Copy-Item -Path $apkSrc -Destination $desktop1 -Force
    Write-Host "Copied to $desktop1 (Size: $((Get-Item $desktop1).Length / 1MB) MB)"
    if (Test-Path "C:\Users\laksh\Desktop") {
        Copy-Item -Path $apkSrc -Destination $desktop2 -Force
        Write-Host "Copied to $desktop2"
    }
} else {
    Write-Error "APK source not found!"
}
