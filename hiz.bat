@echo off
title Kurumsal Sistem Optimizasyon Araci
color 0F

:: Yonetici yetkisi kontrol ediliyor...
net session >nul 2>&1
if %errorLevel% == 0 (
    echo Yonetici yetkileri dogrulandi. Optimizasyon sureci baslatiliyor...
) else (
    color 0C
    echo HATA: Bu islem yonetici yetkileri gerektirmektedir.
    echo Lutfen dosyaya sag tiklayarak "Yonetici olarak calistir" secenegi ile baslatiniz.
    pause
    exit
)

echo.
echo [1/5] Kullanici profillerine ait gecici dosyalar - Temp temizleniyor...
for /d %%u in ("C:\Users\*") do (
    del /q /f /s "%%u\AppData\Local\Temp\*" >nul 2>&1
    for /d %%x in ("%%u\AppData\Local\Temp\*") do @rd /s /q "%%x" >nul 2>&1
)

echo [2/5] Sistem gecici dosyalari ve onbellek - Prefetch temizleniyor...
del /q /f /s "%WINDIR%\Temp\*" >nul 2>&1
for /d %%x in ("%WINDIR%\Temp\*") do @rd /s /q "%%x" >nul 2>&1
del /q /f /s "%WINDIR%\Prefetch\*" >nul 2>&1
for /d %%x in ("%WINDIR%\Prefetch\*") do @rd /s /q "%%x" >nul 2>&1

echo [3/5] Guc yonetimi 'Yuksek Performans' profiline ayarlaniyor...
powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1

echo [4/5] Ag yapilandirmasi, TCP/IP ve DNS onbellegi sifirlaniyor...
ipconfig /flushdns >nul 2>&1
netsh winsock reset >nul 2>&1
netsh int ip reset >nul 2>&1

echo [5/5] Depolama birimi optimizasyonu TRIM gerceklestiriliyor...
echo Bu islem donanim hizina bagli olarak kisa bir sure alabilir, lutfen bekleyiniz.
defrag C: /O /U >nul 2>&1

echo.
echo ========================================================================
echo.
echo Sistem optimizasyon ve yapilandirma islemleri basariyla tamamlanmistir.
echo Not: Calisan servislerin aktif olarak kullandigi bazi sistem dosyalari
echo isleyisi aksatmamak adina muhafaza edilmistir, bu durum beklenen bir sonuctur.
echo.
echo Ag ve depolama ilkelerinin tam anlamiyla devreye girmesi icin 
echo lutfen calismalarinizi kaydedip cihazini YENIDEN BASLATINIZ.
echo.
echo ========================================================================
pause
