@echo off
chcp 65001 > nul
echo =========================================================================
echo   تثبيت موديول إدارة المقاولات العراقية في سيرفر Odoo 19 (Windows)
echo =========================================================================
echo.

:: Check Admin Rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [تنبيه] يرجى تشغيل هذا الملف كمسؤول (Right Click - Run as Administrator)
    echo للتمكن من نسخ الملفات إلى مجلد Program Files وإعادة تشغيل خدمة السيرفر.
    echo.
    pause
    exit /b 1
)

set SOURCE_DIR=%~dp0
set ODOO_SERVER_ADDONS=C:\Program Files\Odoo 19.0.20260913\server\odoo\addons\iraqi_contracting_management
set ODOO_CUSTOM_ADDONS=C:\Program Files\Odoo 19.0.20260913\server\addons\iraqi_contracting_management

echo 1. جاري نسخ الموديول إلى مجلد الإضافات الرئيسي (Odoo Addons)...
xcopy "%SOURCE_DIR%*" "%ODOO_SERVER_ADDONS%\" /E /I /Y /Q > nul

echo 2. جاري نسخ الموديول إلى مجلد الإضافات المخصصة (Custom Addons)...
xcopy "%SOURCE_DIR%*" "%ODOO_CUSTOM_ADDONS%\" /E /I /Y /Q > nul

echo 3. جاري إعادة تشغيل خدمة سيرفر Odoo 19 لتحديث الموديولات...
net stop odoo-server-19.0
net start odoo-server-19.0

echo.
echo =========================================================================
echo   تم تنزيل وتثبيت الموديول بنجاح في السيرفر!
echo =========================================================================
echo   الخطوات المتبقية داخل واجهة Odoo 19:
echo   1. تفعيل وضع المطور (Developer Mode).
echo   2. التوجه إلى قائمة التطبيقات (Apps) والضغط على (Update Apps List).
echo   3. البحث عن "iraqi_contracting_management" أو "إدارة المقاولات" والضغط على Install.
echo =========================================================================
echo.
pause
