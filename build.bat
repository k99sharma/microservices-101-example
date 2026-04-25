@echo off
echo ================================
echo Building all microservices...
echo ================================

echo.
echo [1/4] Building Eureka Server...
cd microservices101-eureka-server
call mvn clean package -DskipTests
if %errorlevel% neq 0 exit /b %errorlevel%

echo.
echo [2/4] Building Product Service...
cd ../microservices101-product-service
call mvn clean package -DskipTests
if %errorlevel% neq 0 exit /b %errorlevel%

echo.
echo [3/4] Building Order Service...
cd ../microservices101-order-service
call mvn clean package -DskipTests
if %errorlevel% neq 0 exit /b %errorlevel%

echo.
echo [4/4] Building Gateway...
cd ../microservices101-gateway
call mvn clean package -DskipTests
if %errorlevel% neq 0 exit /b %errorlevel%

echo.
echo ================================
echo All services built successfully!
echo ================================

cd ..
pause
